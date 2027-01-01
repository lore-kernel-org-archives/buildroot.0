Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2F8606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 09:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gikDlZ9b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A35180AAA;
	Fri,  1 Jan 2027 09:58:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qsC46IQurDqF; Fri,  1 Jan 2027 09:58:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 78A5980887
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798797495;
	b=ir8yPgLCAq3MDaNxS3CymblW2NV0QKhzI1hvIEQm2ELsUzN03gJ1bsXKpuTUhT0LYhWU
	 k5Jm1YRKs+FMX9NbqOQ6G8SP3v1hGtf2euZBCW0MpTt8CSqJbkFvn8q+qcmuvoMCjN1Jr
	 gjWrfjhdtZZ+y1yHQrLisGip3wkoH2vX0xJXvzvZjbRJ5N23TinMP5KJWV+yytEqh5WV3
	 n5dIRrsvMSd2gqHDD/9I5YCbGmpMSpFhXjs3KDEK8eKwiN1GUN+y+TebA75gvjg77MMg6
	 eeFYZut5PguaffCGnJ63Fn+cM3NhlpuNx6SrwAgGLMae5z8AzTH2cvPPn4gvpKG5nvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798797495;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=OMPctqj0OB9vvz/HC+5gRRjytYTOEu0tdzJNf6dCqxM=;
	b=iyVDK3OhZnFU6OT72jQ8f5hWHoL4mYTWpmIHLmah6kB5ZGMcZ9CGCpPyj8jnHJ88iVu3
	 pPnaZA0n97ngUElA+5PJ0NehcgPNw0XuhIlgPfDa+ljCOAVPS4FhCJbPsNjgrVlsyyd/z
	 Lx8A5HosTBgHVBJd4p7t1OPJBipbHPX9YdyedZkd/SP0An9THyrhCusUV9YWPvHmcNSKT
	 /nCHpX0vbnjUO5066L+s3AaTH2Viw58SN0M51Sp6czJvZUi77vIq+4XiVCCdHu8X5U6w/
	 rHN1GohJIg+cFH25tQboi0U2DNcmZslYpq6JJ0z8d+JqyFlHUV5URVF9u77wcFn1COA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798797495;
	bh=OMPctqj0OB9vvz/HC+5gRRjytYTOEu0tdzJNf6dCqxM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=gikDlZ9bUFerY5D2bmnBJHCSB4jDPFoiWTBnTjrTK1EJu9gIHusazYEChAM0mjnZE
	 YVfNY8uJcSDc+CPsep4e/Nx0baMFTJdVTrqSBcQYRNeMjZHko0vYgG2wR5p8qf3E8T
	 CpDIRMkDEhZccpP0H/47Nq51HTjX5F1jAJlSEQWzSUJ3VfWu61GcW6AMT2r/5dfyJi
	 K7j3V+9ggSUZcTkIOs6SmnQs/K6LK7Hl8VKMuXXI0+U2dWZ5wvkp4CKsIFpQJh5PUS
	 eIk/3T75gQtUK+hU2TkXyHbTpG6QNm2dzyKrXiML9rwrOM5sHV6Qa9za4cdoQ0T61Y
	 g8xDMj+aRePXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 78A5980887;
	Fri,  1 Jan 2027 09:58:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 52838E2E
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 09:58:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9F143400F5
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 09:57:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L-eMbU81j-6I for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 09:57:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7CF0340055
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7CF0340055
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 09:57:43 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 7CDA9C63A0E;
 Fri,  1 Jan 2027 09:57:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 53E36608D0;
 Fri,  1 Jan 2027 09:57:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2F8B51155006C; Fri, 01 Jan 2027 10:57:39 +0100 (CET)
Date: Fri, 1 Jan 2027 10:57:39 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, 
 =?utf-8?B?SsOpcsO0bWU=?= Pouiller <jezz@sysmic.org>
Message-ID: <azd3r5u5kOGdjPte@windsurf>
References: <179875075989.3522761.1014226129160875357@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179875075989.3522761.1014226129160875357@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [RFC PATCH] package/apitrace: limit to the major
 architectures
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Thu, Dec 31, 2026 at 09:59:19PM +0100, Giulio Benetti wrote:
> apitrace uses std::atomic<uint64_t> since version 12.0. On 32-bit
> architectures without 64-bit atomic instructions it fails to link:
> 
>   undefined reference to `__atomic_load_8'
>   undefined reference to `__atomic_store_8'
> 
> Linking with libatomic fixes it, but upstream refused that change [1]:
> such architectures are out of scope, the code relies on atomics being
> fast, and there are known endianness issues. They asked to package
> apitrace only for the major CPUs.
> 
> So allow only x86, x86-64, little-endian ARM and AArch64, without the
> older x86 and ARM CPUs that lack 64-bit atomic instructions.
> 
> 2025.02.x has version 10.0 and is not affected.
> 
> [1] https://github.com/apitrace/apitrace/pull/1012
> 
> Fixes:
> https://autobuild.buildroot.org/results/0030173259ae1145ed13e8378c8aa80285aeb403
> https://autobuild.buildroot.org/results/e07ecf63f8265ed9fe793850a8cf42d5a4387bd8
> https://autobuild.buildroot.org/results/b7d85729f0ed76b756ec7577c7a8ee5ebb5a36ea
> https://autobuild.buildroot.org/results/517aee068488147198d058f9e7a7dbb624abdfd2
> 
> Fixes: aec2f2ddc44d ("package/apitrace: bump to version 13")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
> Do we agree with upstream on dropping all these architectures?

Yes, I'm fine with this.

Indeed, if we end up having other issues with architectures they don't
support, they will reject our bug reports anyway.

> diff --git a/package/apitrace/Config.in b/package/apitrace/Config.in
> index 44bd696431..aba69faf01 100644
> --- a/package/apitrace/Config.in
> +++ b/package/apitrace/Config.in
> @@ -1,4 +1,14 @@
> +config BR2_PACKAGE_APITRACE_ARCH_SUPPORTS
> +	bool
> +	# Upstream only wants to support the major CPUs, and the code
> +	# needs 64-bit atomic instructions
> +	default y if BR2_aarch64 || BR2_x86_64
> +	default y if BR2_arm && !BR2_ARM_CPU_ARMV4 && !BR2_ARM_CPU_ARMV5 && \
> +		!BR2_arm1136j_s && !BR2_arm1136jf_s

Isn't that pretty much the same as asking for ARMv7-A ?

> +	default y if BR2_TOOLCHAIN_X86_HAS_SYNC_8

Using BR2_TOOLCHAIN_X86_HAS_SYNC_8 here doesn't make sense, since
BR2_TOOLCHAIN_X86_HAS_SYNC_8 is about __sync intrinsics, not __atomic
intrinsics. For __atomic intrinsics, we do not have size-specific
Config.in options like we have for __sync, because thanks to
libatomic, __atomic intrinsics are basically available virtually
everywhere.

So, I would suggest to have really the list of CPU architectures that
they support:

     default y if BR2_aarch64
     default y if BR2_arm && BR2_ARM_CPU_ARMV7A
     default y if BR2_x86_64
     default y if ...

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
