;;; early-init.el --- 启动前设置（由 Org 生成） -*- lexical-binding: t; -*-
;; 本文件由 org_configs/self_config.org 生成；请修改 Org 源文件，不要直接改本文件。

;;; 软件包激活
;; 内置默认 t：Emacs 在读取 init.el 之前按默认目录激活软件包。
;; 本配置选择 nil：init.el 设置 package-user-dir 后显式调用 package-initialize，
;; 避免同一批插件被激活两次。删除 init.el 中的显式调用时，应把这里改回 t。
(setq package-enable-at-startup nil)

;;; 启动期垃圾回收与文件名处理
;; 先保存启动前的值；只改当前 Emacs 进程，初始化结束后恢复，不写入系统环境。
(defconst liyunfeng/early-init-gc-cons-threshold gc-cons-threshold
  "启动前 gc-cons-threshold 的原值；内置默认 800000 字节。")

(defconst liyunfeng/early-init-file-name-handler-alist file-name-handler-alist
  "启动前 file-name-handler-alist 的原值；本机 Emacs 31.1 为 4 个处理函数。")

;; 内置默认 800000 字节（约 0.8 MB）；启动期改为最大值，基本关闭阈值触发。
(setq gc-cons-threshold most-positive-fixnum)

;; 加载配置期间清空，减少文件名处理开销。
;; 恢复时保留 init.el 加载期间新注册的处理函数，再补回原有条目，避免丢失 epa-file 等。
(setq file-name-handler-alist nil)

(defun liyunfeng/early-init-restore ()
  "恢复启动期临时修改的垃圾回收与文件名处理设置。"
  (setq gc-cons-threshold liyunfeng/early-init-gc-cons-threshold
        file-name-handler-alist
        (append file-name-handler-alist liyunfeng/early-init-file-name-handler-alist)))

;; after-init-hook 在 init.el 执行完毕后运行；普通启动与 daemon 启动都适用。
(add-hook 'after-init-hook #'liyunfeng/early-init-restore)
