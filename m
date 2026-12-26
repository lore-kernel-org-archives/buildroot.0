Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9E9606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lZp6ylll
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BB70C405AD;
	Sat, 26 Dec 2026 20:53:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dk4ylqgV2jGZ; Sat, 26 Dec 2026 20:53:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DBD194058C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798318426;
	b=Kp/dFDzjtWwRyTjjhoZ/34m97j4gpVaCxbz7HL5aQ6C6QFl0lHT3f8zUMVOt2IPbNeRZ
	 lfOOjND+Tf7RkerECIAN8YAFMwGuISkzwILHCwyIWfqHbhZ/br4BQ5giI1OIuDJ9ZMFXO
	 D/JKntMD1USqMMLRJCschkMnu5B3vil2VMcuB5g2Zs02CfkyLnO0rYzWqqCDCQjPjLr7B
	 qt7eH/EWTYqTXOfPqirVUkwLQJsZIzwngyrHP/JEiJBQeT8VxOI6vILWHDYQifSZ7EDjo
	 qJaGNQUDs9E58/zPMg8+EI8Rgnc6KFxZ6j4VNRNcHfbiJx7IyNwKDzHJXT/MtoyksAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798318426;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=eqS6lfyZKkWq/f7Cecnh92VGJnhe4w3TRejs4XFC8r0=;
	b=OCmzcKyrfBh44T81iGmNoJz7AfHKSibw5nql5jGbAT4DW6xaL+UfA6cJUUk6J6CmbEcV
	 NjKfOJjhQR1Y695szJEoep2av4nyDFA1+2SL/5e4k0Pb+HuonxtnCL7xfDNH6UsJY6xvT
	 DLZ2Wil0ZPKgIitUfRKOSgchk8kHjkDoDXwoeRlK6USxvRhdYfEM+BrCuFzTh2rsREBZv
	 WoQm2JO3hFfTqq4w6beXXaQAMbOTZyBdIaE8iFOLGhzIaqotuVHfBjq1ED+TS5T33EcmB
	 GMduKRNguDTXIifvwFmmA4Q4a/6UABXwrFpbzY4b6DXEVu9o1FHNav1Ppps92rqmXHA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798318425;
	bh=eqS6lfyZKkWq/f7Cecnh92VGJnhe4w3TRejs4XFC8r0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=lZp6ylll0Zi/g0m0L1VszqF20Gp04Z48IetMizt5APlEak9CXaPztDNkjcnng/CfI
	 cFrN15vShAu2TabzO7xUnLGBbo9/vVYKRux29KyeVpYaa/1hXQXTl382z5LqgTJbqr
	 vX7iCmex7QlxXX3TQqq8A9K4kyxgEt+mFSZSv9WVyaWBnXaZJ9S3oky7o0Pdu6qZIS
	 Y3q6BcI7/OtVLyEbw/t9wsNDlUkcY2j2m4wuOyJevkRs++C2uxBA6eeUF58NFJZeMI
	 nLI3CGU6D1nJ3fhhvc5abpq90N9Cf+whBjsIDbHefysWZNXbxlaqraI4YWomn3Nr4C
	 2VW0uUVOpN1VQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBD194058C;
	Sat, 26 Dec 2026 20:53:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BEFB8D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:53:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A52DE405A1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:53:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZREUIW1JSJU1 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:53:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 235C440565
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 235C440565
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:53:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 9F0744E41AD2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:53:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5FD84608A6;
 Sat, 26 Dec 2026 20:53:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 25C3611550051; Sat, 26 Dec 2026 21:53:36 +0100 (CET)
Date: Sat, 26 Dec 2026 21:53:35 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>
Message-ID: <azApDHhSPdyjZX5x@windsurf>
References: <20261118114406.3000754-1-yegorslists@googlemail.com>
 <20261118114406.3000754-2-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261118114406.3000754-2-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/2] linux: switch the xenomai extension to
 Dovetail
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 12:44:06PM +0100, Yegor Yefremov via buildroot wrote:
> Since 3.3, Xenomai only supports the Dovetail interrupt pipeline:
> Adeos/I-pipe support was removed, and prepare-kernel.sh now rejects
> the --adeos option:
> 
>   prepare-kernel.sh: unknown flag: --adeos=...
> 
> Replace BR2_LINUX_KERNEL_EXT_XENOMAI_ADEOS_PATCH with
> BR2_LINUX_KERNEL_EXT_XENOMAI_DOVETAIL_PATCH, passed to prepare-kernel.sh
> with --dovetail, which Xenomai 3.2.x already supports. The option can be
> left empty when the kernel already contains Dovetail, e.g. when it is
> built from the linux-dovetail tree. As an I-pipe patch can't be used as
> a Dovetail patch, the old option is not migrated, but added to
> Config.in.legacy.
> 
> Drop --default too: it only made prepare-kernel.sh skip the questions
> about the kernel tree and architecture, which are always passed, and
> is a no-op since Xenomai 3.3.
> 
> Also update the help texts that still mention Adeos.
> 
> This is a preparation for the bump to Xenomai 3.3.3.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Are you sure we can drop Adeos support like this? The Xenomai version
used in package/xenomai/ is configurable, so people might be using
older versions that still use Adeos. Especially in this world, people
are likely to still be using old stuff as migrating to newer kernel
versions is a bit complicated.

But of course, at some point, we will have to get rid of this. Is now
the right time? Or do we need to have Adeos and Dovetail support side
by side for a while? I honestly don't know.

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
