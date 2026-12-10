(define-module (unsubstantiate packages nvidia)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix build-system pyproject)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (gnu packages python-build)
  #:use-module (gnu packages python-xyz)
  #:use-module (nongnu packages nvidia))

;; WIP: NVML (libnvidia-ml.so) must match the running kernel module
(define %nvidia-driver nvidia-driver-595)

(define python-nvidia-ml-py/system-driver
  (package
    (inherit python-nvidia-ml-py)
    (inputs (modify-inputs (package-inputs python-nvidia-ml-py)
              (replace "nvidia-driver" %nvidia-driver)))))

(define-public nvitop
  (package
    (name "nvitop")
    (version "1.7.2")
    (source
     (origin
       (method url-fetch)
       (uri (pypi-uri "nvitop" version))
       (sha256
        (base32 "16a6rlrpd1ykpzihyvhr13x3qz4skysxx7wc5b5pl8k17zfxdfch"))))
    (build-system pyproject-build-system)
    (arguments
     (list #:tests? #f))                ;no tests suite
    (native-inputs (list python-setuptools))
    (propagated-inputs (list python-nvidia-ml-py/system-driver python-psutil))
    (supported-systems '("x86_64-linux" "aarch64-linux"))
    (home-page "https://github.com/XuehaiPan/nvitop")
    (synopsis "Interactive NVIDIA GPU process viewer")
    (description
     "@command{nvitop} is an interactive process viewer for NVIDIA GPUs, in
the spirit of @command{htop}.  It shows per-process GPU and host resource
usage, can kill or signal processes from the tree view, and also provides
@command{nvisel}, a tool to select free devices for @env{CUDA_VISIBLE_DEVICES}.
It talks to the GPU through the proprietary @acronym{NVML, NVIDIA Management
Library}.")
    (license (list license:asl2.0 license:gpl3))))
