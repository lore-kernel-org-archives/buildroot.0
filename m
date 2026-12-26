Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E86B606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 17:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CU3JOM7t;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=Ez1MkHsX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 23C2F80CC2;
	Sat, 26 Dec 2026 17:29:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I3J8Bn7L8WfR; Sat, 26 Dec 2026 17:29:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1891E809EC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798306151;
	b=UtydGNVBK+xXbVkBK9R/ACfPpnzHByjGDz4jTq3R20JULncBLjVJqSuSZf+Vi87yfhxE
	 W9whO/fVJMdJJbhMVat3EEORkML2SvzE1360HRA5JeG1H3itsIP427axXr3TZTwBJq7ef
	 NyT0ZOzDqMef5fJkP7rKdD7mA5hHS7Z+GR30+t5TPuoiLiepTnXtejr5LwvQ7NVcJ8Bl9
	 KIOBhZyPeXWh44LLGM/Ql65xtLnjIy5iq6hWmAvbYPwnPdg4dMpdlrNDr/FERZB/VcKDH
	 Rpbo1jrWaySc/a34RH95gOdibmLGPTzcjynCdWhzKmFbFpE7XkQZ61mHZ4/Y7hwc1WQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798306151;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 X-Originating-IP:Received:DKIM-Signature:X-Session-ID:
	 X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:From:In-Reply-To:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=KyKNNsIB4NfxRbjTx7PXh3Is/siAZKtTmxe2uE4K7lM=;
	b=iHvDX+7YeEon9bwOvx/RQDA0hlsxASDvDnW6obU7qTe9rkDytqYTLcxfUlyURL000b9m
	 2dQNnaPQg2DJLj58aw7IQJhr/Qa0xL02QskuFJzgi7R/0FP5yF/MSJoWfpJZ4ze9utuD4
	 FYFUOlueq33M/7vex/fDuW4NPssfbIS03sO6lp0cc8wPny5htgh/SCpt8wcOFuwscvirD
	 TRu7uSkXbzifO2QO5xVkJVi095/nMVNCjb7za08Zt/vbaojPRBQ9sF7KetGX1a0ajQkUL
	 EahxzrVt1MlBQqXv+MKl7vdQ0hPP+4aZxLjAEJRuA5gZJU1CA4T3wIzR+5sNg2OTAkA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798306151;
	bh=KyKNNsIB4NfxRbjTx7PXh3Is/siAZKtTmxe2uE4K7lM=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CU3JOM7tsHdUf+lwvMrppTyZecpOfP4OuKSfUdT/K33Ft56WfOkH/0VZIlXijFtoW
	 LgY2v/HOJsFaBtuebKgHC3/JCGtJ6L//yTJP+gBwTCCU1lh80/hYqwREosRN/xAphM
	 SniPKWYmj7w6O80L7/b0cV4koCmgiUx2s2I0fuB4ug+grsmKw9ehbqcvyecBxCfiDL
	 dcXAQQo/rDNyn6+DXW2wCKaIrbL3mY04rT+pNZjonkHfK7EacN1fxez6ttcDQC4YW7
	 Jy3p27AEzMcmZyUX/kJN5BgUGZSVs1QVIXL4BhGvhnc8oSXntzq1qaXXeF9goAK/RC
	 AO+K6JO3Q/4AQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1891E809EC;
	Sat, 26 Dec 2026 17:29:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 94E41266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:29:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 861F640087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:29:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GKJTBVIaGpXx for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 17:29:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E662140082
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=114.111.35.25
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=114.111.35.25;
 helo=cvsmtppost01.nm.naver.com; envelope-from=dungeonlords789@naver.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=naver.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256
 header.s=s20171208 header.b=Ez1MkHsX
Received: from cvsmtppost01.nm.naver.com (cvsmtppost01.nm.naver.com
 [114.111.35.25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E662140082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:29:07 +0000 (UTC)
Received: from nv1m-hmac-real-37 ([10.174.201.121])
 by cvsmtppost01.nm.naver.com with ESMTP id AjMsXFvqTzCKyM7NpbHt+w
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:29:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=naver.com; s=s20171208; 
 t=1798306145; bh=y08UA8Ke8CHmi0IBqogOo3HvBt2Lwj/JhB7Ko13jZ6g=; 
 h=Message-ID:Date:Subject:To:From:From:Subject:Feedback-ID:
 X-Works-Security;
 b=Ez1MkHsX4VGZvd6H+yY964vuO9LC/kRlez+V3jQ92bX91oYmmYl5pM6bWLirvg+7i
 E+IlXpGR5IdHO9ac8PhiLWKG7LM1+CblD3RUKUBlE0xEbhwoDtPL0Rwm+WtFtBC4BX
 acDjtdtxEGXXOjEriaz7Cnssr5k7q22wDmREWEWSgLFX/eVuEZm099YuLSJohFiPPN
 irfSOtC7SIs0zDkBwlH8y6uKE7O4kDqPXbQM2MU1T4pvAdH1OM5o7Z7QwVvv0MMowo
 HnfTtGpwFdTT/aoNrEMLN6gNWLCzDLVWJExe69ITCRhpOOR02Ik/9WvMDsnktuN9Ox
 FcuE6F9um3l+g==
X-Session-ID: OdWSjpDpRTS0mFqsC+nRWA
X-Works-Send-Opt: 4q+NWNkvjHwvb4enW4e0bqb/aBmmjA3YKxM/KxulKxgXKBwkx0eFjAJYKg==
X-Works-Smtp-Source: YqKmKq2lFqJZ+Hm9FAur+6E=
Received: from [172.30.1.76] ([125.132.232.68])
 by cvnsmtp003.nm.naver.com with ESMTP id OdWSjpDpRTS0mFqsC+nRWA
 for <multiple recipients>
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256);
 Sat, 26 Dec 2026 17:29:05 -0000
Message-ID: <83d5423a-e178-4902-bc4b-495e27defa81@naver.com>
Date: Sun, 27 Dec 2026 02:29:04 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: adam.duskett@amarulasolutions.com, Aduskett@gmail.com,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
References: <20261215022635.3586265-1-dungeonlords789@naver.com>
 <ay76JdF2aqLCfRI0@windsurf>
Content-Language: en-US
From: Andrei Cherniaev <dungeonlords789@naver.com>
In-Reply-To: <ay76JdF2aqLCfRI0@windsurf>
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adam, Angelo, can you also check my similar patch to documentation?

https://lists.buildroot.org/pipermail/buildroot/2026-December/818651.html

On 26/12/2026 08.22, Thomas Petazzoni wrote:
> Hello,
>
> Adam, or perhaps Angelo, could you comment on the below patch?
>
> Thomas
>
> On Tue, Dec 15, 2026 at 11:26:35AM +0900, Cherniaev Andrei wrote:
>> Tested on the host machine
>> ```
>> a@Linux:~/buildroot/output/images$ lsb_release -ds
>> Ubuntu 26.04.1 LTS
>> a@Linux:~/buildroot/output/images$ qemu-system-x86_64 --version
>> QEMU emulator version 10.2.1 (Debian 1:10.2.1+ds-1ubuntu3.4)
>> Copyright (c) 2003-2025 Fabrice Bellard and the QEMU Project developers
>> ```
>> Prepare for the test. Install the virtual environment package (if not already present)
>> ```
>> sudo apt update && sudo apt install -y python3-venv python3-pip
>> ```
>> Create and activate a virtual environment
>> ```
>> python3 -m venv myenv
>> source myenv/bin/activate
>> ```
>> Install pexpect via pip
>> ```
>> pip install pexpect
>> ```
>> To test the script was created
>> ```
>> (myenv) a@Linux:~/buildroot$ cat << 'EOF' > test_qemu.py
>> import pexpect
>> import sys
>>
>> qemu_args = [
>>     "-M", "pc",
>>     "-bios", "output/images/OVMF.fd",
>>     "-drive", "file=output/images/disk.img,if=virtio,format=raw",
>>     "-net", "nic,model=virtio",
>>     "-net", "user",
>>     "-serial", "stdio",
>>     "-display", "none"
>> ]
>>
>> child = pexpect.spawn("qemu-system-x86_64", args=qemu_args, timeout=60, encoding="utf-8")
>>
>> # Uncomment the line below to watch the UEFI & kernel boot logs live:
>> # child.logfile = sys.stdout
>>
>> try:
>>     # Wait for Buildroot login prompt
>>     child.expect("buildroot login:")
>>     child.sendline("root")
>>
>>     # Wait for root shell prompt (Buildroot default root has no password)
>>     child.expect(r"# ")
>>
>>     # Run uname -a
>>     child.sendline("uname -a")
>>     child.expect(r"# ")
>>
>>     # Extract and print the output
>>     output_lines = child.before.strip().splitlines()
>>     uname_result = output_lines[-1] if output_lines else ""
>>     print(f"\nCaptured output:\n{uname_result}\n")
>>
>>     # Cleanly shut down the guest
>>     child.sendline("poweroff")
>>     child.expect(pexpect.EOF)
>>
>> except pexpect.EOF:
>>     print("\n--- QEMU exited unexpectedly! Output before exit: ---")
>>     print(child.before)
>> except pexpect.TIMEOUT:
>>     print("\n--- Timed out waiting for prompt! Last output seen: ---")
>>     print(child.before)
>> EOF
>> ```
>> Run the script while your virtual environment is still active
>> ```
>> python test_qemu.py
>> ```
>> The result of the test
>> ```
>> (myenv) a@Linux:~/mystorage/buildroot_qemu/buildroot$ python3 test_qemu.py
>>
>> Captured output:
>> Linux buildroot 6.18.59 #1 SMP PREEMPT_DYNAMIC Tue Dec 15 02:13:25 KST 2026 x86_64 GNU/Linux
>> ```
>> It means the qemu can boot the image.
>>
>> Signed-off-by: Cherniaev Andrei <dungeonlords789@naver.com>
>> ---
>>  board/mender/x86_64/readme.txt      | 11 ++++++-----
>>  configs/mender_x86_64_efi_defconfig |  1 +
>>  2 files changed, 7 insertions(+), 5 deletions(-)
>>
>> diff --git a/board/mender/x86_64/readme.txt b/board/mender/x86_64/readme.txt
>> index 01cf4077b7..ddd73d3094 100644
>> --- a/board/mender/x86_64/readme.txt
>> +++ b/board/mender/x86_64/readme.txt
>> @@ -36,15 +36,16 @@ Run the emulation with:
>>  
>>  qemu-system-x86_64 \
>>      -M pc \
>> +    -bios output/images/OVMF.fd \
>>      -drive file=output/images/disk.img,if=virtio,format=raw \
>>      -net nic,model=virtio \
>>      -net user \
>> -    -serial stdio \
>> -    -bios </path/to/OVMF_CODE.fd>
>> +    -serial stdio
>>  
>> -Note that </path/to/OVMF.fd> needs to point to a valid x86_64 UEFI
>> -firmware image for qemu. It may be provided by your distribution as an
>> -edk2 or OVMF package, in a path such as /usr/share/edk2/ovmf/OVMF_CODE.fd.
>> +Note that OVMF.fd needs to be a valid x86_64 UEFI firmware image for qemu. The 
>> +easiest way is to generate it during the Buildroot build by set 
>> +BR2_TARGET_EDK2. Alternatively it may be provided by your distribution as a 
>> +edk2 or OVMF package, in path such as /usr/share/edk2/ovmf/OVMF_CODE.fd .
>>  
>>  Optional arguments:
>>   - -enable-kvm to speed up qemu. This requires a loaded kvm module on the host
>> diff --git a/configs/mender_x86_64_efi_defconfig b/configs/mender_x86_64_efi_defconfig
>> index 9cd68e5f62..7a3796768c 100644
>> --- a/configs/mender_x86_64_efi_defconfig
>> +++ b/configs/mender_x86_64_efi_defconfig
>> @@ -43,6 +43,7 @@ BR2_TARGET_ROOTFS_EXT2=y
>>  BR2_TARGET_ROOTFS_EXT2_4=y
>>  BR2_TARGET_ROOTFS_EXT2_SIZE="256M"
>>  # BR2_TARGET_ROOTFS_TAR is not set
>> +BR2_TARGET_EDK2=y
>>  BR2_TARGET_GRUB2=y
>>  BR2_TARGET_GRUB2_X86_64_EFI=y
>>  BR2_TARGET_GRUB2_BUILTIN_MODULES_EFI="boot linux ext2 fat squash4 part_msdos part_gpt normal efi_gop loadenv hashsum echo halt gcry_sha256 test regexp sleep"
>> -- 
>> 2.53.0
>>
>> _______________________________________________
>> buildroot mailing list
>> buildroot@buildroot.org
>> https://lists.buildroot.org/mailman/listinfo/buildroot
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
