Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454B0606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 23:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UDPbDTZq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 10FED605F7;
	Fri, 25 Dec 2026 23:22:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OuanOmVaN4PD; Fri, 25 Dec 2026 23:22:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1C5AD60651
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798240944;
	b=OU25FdR7nYbg+6RuaKTAd4PZP7/Gcj7/35r0PHclBxgMCKQPO6KPTwfaqa9bUbGpYb5G
	 W2Pl0zZl1etVqcrNchWsydkHTDuTE47qcC4/B6j8djHEfLnHiLVfYXx85wyJi/grZDeNB
	 WRc0K8tfdyA2GUH2U9YmI1qZYhk1KNwQKxTYciHcEX5kuZjC40uTzZuKl0nvjkMBP3cOn
	 pIxkALt3UYsfUzXcEP2USz1S5hXnZpDuW44Tc/ivJRiNHys8Z1ZAIiBdxYDOJe60FGc6G
	 ybFpqzZX05uMGs3gGHYLvzeCLwRlHYSHOAMWtuX4FGvOY5B5eQSsL7wkthKtN+er4ow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798240944;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=bwQu2wstRYfGaKHy7bZybX0Q4FVNhsFUc7p/1IN7fKw=;
	b=NnZbpUC7vSqffbuHFYCZMvA9JrlDA3wAhKQ2jZPd1AqqVRYuYdcrgOqMsGIKTVPbqbMy
	 F2ldIA6b7FzUOds81u1KhzrtKd7vi7inkIEIYoGRaKo550whXFTPNwM2d54om1d0Z4L/v
	 AFDTB+s4l8atRuMEJAmw3ciwjXJeU84AFKENJC5ESn0sGTKAKcWV+AGwxvbvklPkzxXUA
	 0ycGylOnfKM+UA1OinRaZp/tVokJdKNdG7n1Vn8i60/GrBOzXH8AXa0R7viKo/XdNYBH5
	 YHFTZrs+PtYyz64vyPxGDmsbW3UpEC97uGDBbLxAQUn4KBjfn4L63HzTIk27O7vOHUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798240944;
	bh=bwQu2wstRYfGaKHy7bZybX0Q4FVNhsFUc7p/1IN7fKw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UDPbDTZqVSYxQAvorg6acHU5zjuuFaw/YZuBDVAKujRstGnpMH+ZpPjehgPNc2hwT
	 jzdc+PhMsD8o/o/zTYpj4+rGai0MDZL7WsoBMxx4avEKFLVozYnFKK8v0LXDS13YCm
	 sh7vq02gtvEb1MViZsogJPHydyJ0u06g2AApzTxvl1GUWiseR4urp8eiVGuRiH081o
	 u3nf4/yQEZP7ZbOuMt4AVeDfYv+e/qiFpiUVYHRi4VVEFyVirMwo4fnCRd7ZRlCDA6
	 g4tNH1TePlQntElajWCN0FQrNP8DaQxVRzkf0Rs8dz0ArNCnR9YwXR6WNdE3Joo4f6
	 e973ighSUpGAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C5AD60651;
	Fri, 25 Dec 2026 23:22:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 09EDF6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:22:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EFF40400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:22:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KJZcmfW_93wJ for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 23:22:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A2E8F40042
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A2E8F40042
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:22:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 7C6E41A1C27;
 Fri, 25 Dec 2026 23:22:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3862E602EC;
 Fri, 25 Dec 2026 23:22:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4A7591155006C; Sat, 26 Dec 2026 00:22:15 +0100 (CET)
Date: Sat, 26 Dec 2026 00:22:15 +0100
To: Cherniaev Andrei <dungeonlords789@naver.com>
Cc: buildroot@buildroot.org, adam.duskett@amarulasolutions.com, 
 Aduskett@gmail.com, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <ay76JdF2aqLCfRI0@windsurf>
References: <20261215022635.3586265-1-dungeonlords789@naver.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215022635.3586265-1-dungeonlords789@naver.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] board/mender: switch to edk2 from
 buildroot
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Adam, or perhaps Angelo, could you comment on the below patch?

Thomas

On Tue, Dec 15, 2026 at 11:26:35AM +0900, Cherniaev Andrei wrote:
> Tested on the host machine
> ```
> a@Linux:~/buildroot/output/images$ lsb_release -ds
> Ubuntu 26.04.1 LTS
> a@Linux:~/buildroot/output/images$ qemu-system-x86_64 --version
> QEMU emulator version 10.2.1 (Debian 1:10.2.1+ds-1ubuntu3.4)
> Copyright (c) 2003-2025 Fabrice Bellard and the QEMU Project developers
> ```
> Prepare for the test. Install the virtual environment package (if not already present)
> ```
> sudo apt update && sudo apt install -y python3-venv python3-pip
> ```
> Create and activate a virtual environment
> ```
> python3 -m venv myenv
> source myenv/bin/activate
> ```
> Install pexpect via pip
> ```
> pip install pexpect
> ```
> To test the script was created
> ```
> (myenv) a@Linux:~/buildroot$ cat << 'EOF' > test_qemu.py
> import pexpect
> import sys
> 
> qemu_args = [
>     "-M", "pc",
>     "-bios", "output/images/OVMF.fd",
>     "-drive", "file=output/images/disk.img,if=virtio,format=raw",
>     "-net", "nic,model=virtio",
>     "-net", "user",
>     "-serial", "stdio",
>     "-display", "none"
> ]
> 
> child = pexpect.spawn("qemu-system-x86_64", args=qemu_args, timeout=60, encoding="utf-8")
> 
> # Uncomment the line below to watch the UEFI & kernel boot logs live:
> # child.logfile = sys.stdout
> 
> try:
>     # Wait for Buildroot login prompt
>     child.expect("buildroot login:")
>     child.sendline("root")
> 
>     # Wait for root shell prompt (Buildroot default root has no password)
>     child.expect(r"# ")
> 
>     # Run uname -a
>     child.sendline("uname -a")
>     child.expect(r"# ")
> 
>     # Extract and print the output
>     output_lines = child.before.strip().splitlines()
>     uname_result = output_lines[-1] if output_lines else ""
>     print(f"\nCaptured output:\n{uname_result}\n")
> 
>     # Cleanly shut down the guest
>     child.sendline("poweroff")
>     child.expect(pexpect.EOF)
> 
> except pexpect.EOF:
>     print("\n--- QEMU exited unexpectedly! Output before exit: ---")
>     print(child.before)
> except pexpect.TIMEOUT:
>     print("\n--- Timed out waiting for prompt! Last output seen: ---")
>     print(child.before)
> EOF
> ```
> Run the script while your virtual environment is still active
> ```
> python test_qemu.py
> ```
> The result of the test
> ```
> (myenv) a@Linux:~/mystorage/buildroot_qemu/buildroot$ python3 test_qemu.py
> 
> Captured output:
> Linux buildroot 6.18.59 #1 SMP PREEMPT_DYNAMIC Tue Dec 15 02:13:25 KST 2026 x86_64 GNU/Linux
> ```
> It means the qemu can boot the image.
> 
> Signed-off-by: Cherniaev Andrei <dungeonlords789@naver.com>
> ---
>  board/mender/x86_64/readme.txt      | 11 ++++++-----
>  configs/mender_x86_64_efi_defconfig |  1 +
>  2 files changed, 7 insertions(+), 5 deletions(-)
> 
> diff --git a/board/mender/x86_64/readme.txt b/board/mender/x86_64/readme.txt
> index 01cf4077b7..ddd73d3094 100644
> --- a/board/mender/x86_64/readme.txt
> +++ b/board/mender/x86_64/readme.txt
> @@ -36,15 +36,16 @@ Run the emulation with:
>  
>  qemu-system-x86_64 \
>      -M pc \
> +    -bios output/images/OVMF.fd \
>      -drive file=output/images/disk.img,if=virtio,format=raw \
>      -net nic,model=virtio \
>      -net user \
> -    -serial stdio \
> -    -bios </path/to/OVMF_CODE.fd>
> +    -serial stdio
>  
> -Note that </path/to/OVMF.fd> needs to point to a valid x86_64 UEFI
> -firmware image for qemu. It may be provided by your distribution as an
> -edk2 or OVMF package, in a path such as /usr/share/edk2/ovmf/OVMF_CODE.fd.
> +Note that OVMF.fd needs to be a valid x86_64 UEFI firmware image for qemu. The 
> +easiest way is to generate it during the Buildroot build by set 
> +BR2_TARGET_EDK2. Alternatively it may be provided by your distribution as a 
> +edk2 or OVMF package, in path such as /usr/share/edk2/ovmf/OVMF_CODE.fd .
>  
>  Optional arguments:
>   - -enable-kvm to speed up qemu. This requires a loaded kvm module on the host
> diff --git a/configs/mender_x86_64_efi_defconfig b/configs/mender_x86_64_efi_defconfig
> index 9cd68e5f62..7a3796768c 100644
> --- a/configs/mender_x86_64_efi_defconfig
> +++ b/configs/mender_x86_64_efi_defconfig
> @@ -43,6 +43,7 @@ BR2_TARGET_ROOTFS_EXT2=y
>  BR2_TARGET_ROOTFS_EXT2_4=y
>  BR2_TARGET_ROOTFS_EXT2_SIZE="256M"
>  # BR2_TARGET_ROOTFS_TAR is not set
> +BR2_TARGET_EDK2=y
>  BR2_TARGET_GRUB2=y
>  BR2_TARGET_GRUB2_X86_64_EFI=y
>  BR2_TARGET_GRUB2_BUILTIN_MODULES_EFI="boot linux ext2 fat squash4 part_msdos part_gpt normal efi_gop loadenv hashsum echo halt gcry_sha256 test regexp sleep"
> -- 
> 2.53.0
> 
> _______________________________________________
> buildroot mailing list
> buildroot@buildroot.org
> https://lists.buildroot.org/mailman/listinfo/buildroot

-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
