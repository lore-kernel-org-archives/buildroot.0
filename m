Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18E9606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 12:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nUaX6PT/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 658B880A78;
	Sun, 27 Dec 2026 12:06:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uq0Y01lXAOgH; Sun, 27 Dec 2026 12:06:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 87EAC809F5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798373170;
	b=fu7XAqYx7MiIMPHNB6ezqo7DWYnM4uv1AFEWDfC8LR16WFp3dxT1+TPu+JGw7Pq+1W4M
	 LJ6DN4Cdd6y8on9ejw4wWl27/Pq1IMOh7oxQsmJv1t3aGX8tnRnoPd31q5e4Cgk4l8KYa
	 2gdEg5eP1eGRnElHuguHcLCWDGcSlMvDp17q+Qdpwr88YQYEDvoIeAO1ZlIkMB0W1LRcy
	 QtRa3GTwLiG5EyLK7CHNUbycBXRz/C7EovRXD41DxTONh3DF3Wp83+3fzFF38EOxo8znf
	 h2cmswo48aoSp67UGupF6jFsWuVpn/v4w2bITMCOFXHvKE24GZG8W0koC8lV8Ssy+8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798373170;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=LMy7C+mHPVkR4EjrSyC0ERqMb6lyywdz5ewK3sZOkFE=;
	b=mk4K+9BZC7gNuytghAvBAauxIi8kp0uwm9AQWRjatloYKWZwNn4W5o8InkU/FwpLMe4q
	 3TFRh3WI+eWJfiBB+WASZv2vm6SUMe83DU+UL4JHSRREnYH78bZlPzvitJ/8GKDHLS6MO
	 rRNqSo5hrxQ0VYVGKBn4Pgmk4eDZHOGkrXEJWY6cPEvbG9CuvE2yzkFjH2RH0ZuqDJMeL
	 vtVk8OZ1CXI2/oe7uCOJb+PdX8XGc3kfGSJNrk0HY3qAIDbAR2sMWquXCohlJE19ds/3e
	 x6sxO4tvXYOGwNpv9j7ALvVBTSytKg9th1xEdIgH4LMPnApxm7iRV9H90eWEALW2v0Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798373170;
	bh=LMy7C+mHPVkR4EjrSyC0ERqMb6lyywdz5ewK3sZOkFE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nUaX6PT/vInAKbTFg+tXdzXHYgubGUxLqOE98V8lP1nfoNeS1Q4mKjcmc/0lmzvMR
	 gfnnCc3dWAYJM56OXwizxzQrvzPTYvWO2AU7VUYptrNUXyeoUoKoauCo8Xentojoxo
	 QHPsx8zGEN+jKoRokQoeMU8VGj1nxADvRCS5IUyaIL1rwPSKzbd47JJ1joodGU75m1
	 N8qQH5bb4W4e3LwTRDlcggvFXNRCQq/cu/YJDc5Tf6ryFBJau/Gw0A9QobW5s3CU1N
	 Ks2T6o/QhgPj28EzRDo9Y9HaIMEyhim6/gUNQdS2icfJHpMGaHveB69OakQ/G7j7xR
	 kB4YiJsrSwqfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 87EAC809F5;
	Sun, 27 Dec 2026 12:06:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 84673D1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 12:06:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 75CD040396
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 12:06:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jCSmupUMaLW2 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 12:06:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D17F2404D0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D17F2404D0
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 12:06:05 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 980E8B0054E;
 Sun, 27 Dec 2026 13:06:00 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 27 Dec 2026 13:06:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 13:06:00 +0100
To: Ozan Durgut <ozan.durgut@analog.com>
Cc: buildroot@buildroot.org, ADI Linux Factory <linux@analog.com>, Ozan
 Durgut <ozan@ozandurgut.com>
In-Reply-To: <20261208154051.2206901-1-ozan.durgut@analog.com>
References: <20261208154051.2206901-1-ozan.durgut@analog.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <bd8c646ba011c709abfcba27bf677e2c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] configs/alif_devkit_e8_defconfig: new
 defconfig
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ozan,

Thanks for the patch. I have few comments.

Since this defconfig is using vendor kernel/tf-a, could you
rename it to "alif_devkit_e8_vendor_defconfig" please?

Since you intend to work on the upstream support, we may at some
point introduce in Buildroot a alif_devkit_e8_defconfig using the
upstream components with an early support. Then you might remove
the vendor variant when the upstream support will be complete.
It might be useful to have both the upstream and the vendor
versions for some time.

On 08/12/2026 16:40, Ozan Durgut via buildroot wrote:
> Add a defconfig for the Alif Ensemble DevKit-E8, which has two
> Cortex-A32 cores and runs everything in place from the on-chip MRAM.
> TF-A, the kernel and a cramfs root filesystem with XIP are all stored
> there, and no external storage is used.
> 
> Neither Linux nor TF-A support the Ensemble family in mainline yet, so
> both are fetched from the Alif vendor trees. TF-A is built as BL32
> (SP_MIN) and jumps directly to the XIP kernel, using
> ARM_LINUX_KERNEL_AS_BL33.
> 
> musl is used instead of glibc because the root filesystem has to fit
> in a 2 MiB MRAM window and the board has only about 8 MiB of RAM.

In Buildroot, we now recommend to use the Bootlin stable glibc
external toolchains, whenever it is possible. Due to this 2MB
size constraint, it is not possible to do so.

Could you add a comment here, giving this justification please?

For example:
"""
Due to this 2MB image size constraint, this defconfig cannot
use any of the Bootlin external toolchains, because they
include C++ support and the libstdc++ library exceed this size
limit.
"""

> The TF-A platform.mk passes ISSI_HYPERRAM_EN, ISSI_FLASH_EN,
> MX_FLASH_EN and AP_HYPERRAM_EN to the compiler with add_define(). When
> one of them is not set, the macro is defined as 1 and the matching
> code is built, but its source file is not added to the build, so the
> link fails with undefined references to hyper_ram_xip_init(),
> init_nor_flash(), init_mx_nor_flash_dtr() or ap_memory_hyperram_init().
> They are set to 0 explicitly. AES_EN is set to 0 as well, to keep AES
> decryption disabled.
> 
> The root filesystem is read-only, so it is not remounted read-write
> and urandom-scripts is disabled. The vendor kernel is built without
> CONFIG_INET, so ifupdown-scripts is disabled too.
> 
> post-image.sh checks that the images fit their MRAM windows and
> generates the ATOC description used by the Alif Security Toolkit to
> program the MRAM. The memory map and the flashing procedure are
> described in readme.txt.

Could you add a comment in the commit log recording your
testing methodology?
Please include any relevant information (if applicable) such as:
- SoC revision
- Board schematics revision
- SETOOLS version

For example:
This defconfig was tested with Ensemble E8 Revision A1,
and flashed with SETOOLS version "DEV V1.112.0".

> Signed-off-by: Ozan Durgut <ozan.durgut@analog.com>
> ---
> 
> Hello,
> 
> This patch adds a defconfig for the Alif Ensemble DevKit-E8, a board
> with two Cortex-A32 cores that boots and runs entirely in place from
> the on-chip MRAM, with no external storage.
> 
> Analog Devices completed its acquisition of Alif Semiconductor on
> 3 November 2026 [1]. I work at ADI, and this patch is a first step
> towards upstream support for the Alif Ensemble microcontrollers. ADI
> will maintain the board files (see the DEVELOPERS entry) and plans to
> send follow-ups for the other boards in the family.
> 
> Neither Linux nor TF-A support the Ensemble family in mainline yet, so
> the defconfig fetches both from the Alif vendor trees (tag
> APSS-v2.3.0) and verifies their hashes.
> 
> I tested this on a DevKit-E8 board. The image built from this patch on
> top of current master (d0d9249957) was flashed with the Alif Security
> Toolkit as described in board/alif/devkit-e8/readme.txt.
> 
> The board needs the Secure Enclave device configuration to be
> programmed together with the images, so the patch ships
> board/alif/devkit-e8/se-device-config.json. The readme explains where
> it comes from.
> 
> The vendor kernel is built without sysfs, so the boot log shows
> "mounting sysfs on /sys failed". This does not affect the console or
> the busybox shell.

This sysfs error message could be addressed either by:

1. enabling the sysfs support in a kernel config fragment
(I guess it was not included to keep a small kernel size)

2. or adding a filesystem overlay providing a fstab that is
not trying the mount sysfs.

See for example configs/mender_x86_64_efi_defconfig which provides
its own fstab. You can start from the fstab from the skeleton in
package/skeleton-init-sysv/skeleton/etc/fstab
Please add a note in the commit log giving the rationale
(sysfs disabled to keep small kernel and overlaid fstab to not
attempt to mount it).

> The GitLab pipeline for this patch on my fork passes, including
> check-package, check-DEVELOPERS and check-symbol:
> 
>   https://gitlab.com/ozan956/buildroot/-/pipelines/3137462903
> 
> The alif_devkit_e8_defconfig build job passes as well:
> 
>   https://gitlab.com/ozan956/buildroot/-/pipelines/3137462941
> 
> [1] 
> https://www.analog.com/en/newsroom/press-releases/2026/11-3-2026-ad-completes-acquisition-of-alif-semiconductor.html
> 
> Best regards,
> Ozan
> 
> 
>  DEVELOPERS                                    |   8 +
>  board/alif/devkit-e8/atoc.json.in             |  34 ++++
>  .../arm-trusted-firmware.hash                 |   2 +
>  .../patches/linux-headers/linux-headers.hash  |   1 +
>  board/alif/devkit-e8/patches/linux/linux.hash |   2 +
>  board/alif/devkit-e8/post-image.sh            |  45 +++++
>  board/alif/devkit-e8/readme.txt               | 111 ++++++++++++
>  board/alif/devkit-e8/se-device-config.json    | 162 ++++++++++++++++++
>  configs/alif_devkit_e8_defconfig              |  31 ++++
>  9 files changed, 396 insertions(+)
>  create mode 100644 board/alif/devkit-e8/atoc.json.in
>  create mode 100644 
> board/alif/devkit-e8/patches/arm-trusted-firmware/arm-trusted-firmware.hash
>  create mode 120000 
> board/alif/devkit-e8/patches/linux-headers/linux-headers.hash
>  create mode 100644 board/alif/devkit-e8/patches/linux/linux.hash
>  create mode 100755 board/alif/devkit-e8/post-image.sh
>  create mode 100644 board/alif/devkit-e8/readme.txt
>  create mode 100644 board/alif/devkit-e8/se-device-config.json
>  create mode 100644 configs/alif_devkit_e8_defconfig
> 

[...]

> diff --git a/board/alif/devkit-e8/readme.txt 
> b/board/alif/devkit-e8/readme.txt
> new file mode 100644
> index 0000000000..f60f9660f3
> --- /dev/null
> +++ b/board/alif/devkit-e8/readme.txt
> @@ -0,0 +1,111 @@
> +Alif Ensemble DevKit-E8
> +=======================
> +
> +This configuration builds a minimal Linux system for the Alif Ensemble
> +DevKit-E8 (DK-E8). The Ensemble E8 has two Cortex-A32 (AArch32) cores,
> +5.5 MiB of on-chip MRAM and about 8 MiB of on-chip SRAM available to
> +Linux. The system executes in place from MRAM: TF-A, the kernel
> +(xipImage) and the root filesystem (cramfs with XIP) all live in MRAM,
> +no external storage is used.
> +
> +Boot chain
> +==========
> +
> +The Secure Enclave (SE) ROM boots from the Application Table Of
> +Contents (ATOC) stored in MRAM. The ATOC starts TF-A on A32 core 0.
> +TF-A (BL32 / SP_MIN, built with ARM_LINUX_KERNEL_AS_BL33) jumps to the
> +XIP kernel directly and passes the device tree address in r2. Linux
> +mounts the cramfs image through the physmap MTD map configured in the
> +kernel defconfig.
> +
> +MRAM layout (the kernel defconfig and the TF-A platform code fix the
> +addresses; bl32.bin is hardcoded in plat/alif/.../platform_def.h):
> +
> +  Address      Size      Image                      Produced by
> +  0x80002000   0xE000    bl32.bin                   
> arm-trusted-firmware
> +  0x80010000   0x10000   devkit-e8.dtb              linux
> +  0x80020000   0x360000  xipImage                   linux
> +  0x80380000   0x200000  rootfs.cramfs              fs/cramfs
> +
> +The 5.5 MiB of MRAM end at 0x80580000. SETOOLS stores the ATOC table 
> and
> +the image certificates right below that address, i.e. at the top of 
> the
> +rootfs window (6624 bytes for the four image entries and the DEVICE 
> entry
> +in atoc.json). rootfs.cramfs therefore has to stay below
> +0x1FE000 bytes. board/alif/devkit-e8/post-image.sh

Could you add a human-readable version of this limit, please?
For example:

0x1FE000 bytes (2040 KiB).

> +fails the build when an image exceeds its window.
> +
> +Sources
> +=======
> +
> +Linux:  https://github.com/alifsemi/linux_alif (tag APSS-v2.3.0,
> +        6.12 based, defconfig devkit_e8, DTS
> +        alif/ensemble/devkit/devkit-e8.dts)
> +TF-A:   https://github.com/alifsemi/trusted-firmware-a_alif
> +        (tag APSS-v2.3.0, platform devkit_e7, also used for the E8)

It is preferable to not include version info or tag names in the
readme.txt, as it requires extra maintenance when updating the
defconfig (it also easy to forget to update). This is the kind of
information that can be recorded in the commit log, if needed.
Technically, we can already see that information in the defconfig
itself.

The repository URL can be kept.

Could you change it to:
"""
Linux:  https://github.com/alifsemi/linux_alif
TF-A:   https://github.com/alifsemi/trusted-firmware-a_alif
"""

> +
> +Both are vendor trees, there is no mainline Linux or U-Boot support 
> for
> +Ensemble yet.

Could you reword the last paragraph to:
"This defconfig uses Linux and U-Boot vendor trees."

This statement will remain true even when you'll start to have support
merged upstream. This will reduce future maintenance.

Your commit log also already mention that there is currently no upstream
support at the time of this submission, which is sufficient.

> +
> +How to build
> +============
> +
> +  make alif_devkit_e8_defconfig
> +  make
> +
> +Output in output/images/:
> +
> +  output/images/
> +  +-- bl32.bin               TF-A SP_MIN
> +  +-- devkit-e8.dtb          device tree
> +  +-- xipImage               XIP kernel
> +  +-- rootfs.cramfs          XIP root filesystem
> +  +-- atoc.json              ATOC description for SETOOLS
> +  `-- se-device-config.json  Secure Enclave device configuration for 
> SETOOLS
> +
> +The ATOC description places every image at the fixed address above
> +("mramAddress") and marks them unsigned.
> +
> +The "DEVICE" entry applies se-device-config.json, the device 
> configuration
> +that the Secure Enclave executes at boot, before the application cores
> +start. It can configure the firewall, pin mux and clocks, and the 
> board
> +needs it to boot Linux. The file used here configures the firewall
> +in "open/flat" mode, see section "Open Firewall configuration" of the 
> Alif
> +Security Toolkit User Guide (AUGD0005). A customized one can be 
> generated
> +with the Alif Conductor tool, see chapter "Conductor Tool Flow" of the
> +same guide.
> +
> +Flashing
> +========
> +
> +Flashing uses the Alif Security Toolkit (SETOOLS), available from
> +https://alifsemi.com. The toolkit talks to the Secure Enclave over
> +the SE-UART USB port of the DevKit.
> +
> +1. Set the boot switch (SW4) to SE mode and connect the SE-UART USB
> +   port.
> +
> +2. In the SETOOLS directory, select the device once:
> +
> +     ./tools-config -p "E8 (AE822FA0E5597LS0) - 5.5 MRAM / 9.75 SRAM" 
> -r A1
> +
> +3. Copy the images and the ATOC description:
> +
> +     cp output/images/bl32.bin output/images/devkit-e8.dtb \
> +        output/images/xipImage output/images/rootfs.cramfs \
> +        <setools>/build/images/
> +     cp output/images/atoc.json \
> +        output/images/se-device-config.json <setools>/build/config/
> +
> +4. Generate the ATOC package and write it to MRAM:
> +
> +     ./app-gen-toc -f build/config/atoc.json
> +     ./app-write-mram -p
> +
> +5. Set SW4 back to the normal boot position and reset the board.
> +
> +Serial console
> +==============
> +
> +The Linux console is UART2 of the Ensemble, 115200 8N1, available on 
> the
> +DevKit's second USB-UART port. The kernel command line comes from the
> +device tree (console=ttyS0).
[...]

Could you send an updated patch addressing those comments, please?

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
