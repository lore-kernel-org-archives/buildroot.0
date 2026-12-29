Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F117606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 20:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WwICNVV6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 69EC54031F;
	Tue, 29 Dec 2026 20:56:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s-3K10INrkVJ; Tue, 29 Dec 2026 20:56:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 73C6A404F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798577786;
	b=kfvEKMHj9N7krOw3HrdgSrxFw4bwFGti8LcEpf/ONtzqcj0lVTXQjz3VPBIt+qe3eRxa
	 uGyYfs1V7/0x4dP+dao0qU8Rmzu9pW11nIIVknphVjbv/hhxHyHj6DokFMCdGarqn/Wxp
	 b9TFlXY9plJpfGQYfY4/xyya1HwOCtqaAsX9POgIdYRjFvxlwJj5j4vHcl7sWqVVQ1NJT
	 XljIHn9WAZ2SVlBnxdZXGC3yJQg6IK6lPJw47+jAGMqsHMcLNalEim3RhXfwrzA1k5kRz
	 wYNvZvOjqnNuefz1gGRIWaadVkJBTtcnnciFofhn3NEeV9x9rovD+vSWhoXRqudzMpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798577786;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=COVZ838gl5MJday9JNBKWm8MVwdYTTdIG+bIiUy8rxM=;
	b=c/hETjZGWsaZtYP66Iie/F7rAtltP+Q/hyQWOnt2IqLK0LI7GmhgZmVpl76qI4zXCMZr
	 iZFaGRFUaFUOX9+99vbsIBXzyiY5OHIrNVzG5/omprFAfyMrjQLk2FX22/FJY1l0nUHfY
	 PwpOE4x7E1Zvp0UidfufJAETsqrteweazseexnHnPkjkPoPK2fGieCVzihTXb8Tes5Ymu
	 pWpnGZHhH7Kht9Xi0um/Anmg7LIIUAnMIEZRpMd2CEVUDmMXcmp75YUCpMvemZ8hT4dyH
	 YGFfGd5aotcDQ6JaIzNfJmgUI8N/gs7s6gwF7+9EppG2Fc4bzLxBKCUmqb98MoWehVg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798577786;
	bh=COVZ838gl5MJday9JNBKWm8MVwdYTTdIG+bIiUy8rxM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WwICNVV6inPsADxoKJ3sI/GI21kbcC5ziXIoAG/f4HIREBc5OuS65Y2LCxcLw/sxR
	 me0BSRadKRWJ4ySzERKKexkdokFOhwRZBnJk7B75h1XCS21QK82CSKe0FkpuT7seGY
	 tt68yehsjGSAQkdqhLdA1lhzkqCgQmnl/whoEpbiRBsmz2Xn7RMT+3ETlK0RgOp4UX
	 k8JlNeAaBR9qoIG06ccP8569rFsd2AsnQMBiLBgirJqgQ3k2QAd6dU3/Di3tacLdCi
	 SwzO0dHnCgRyt6htPD469VTsBqJIKm6JnmQJQ0Tzvoe0tZHNtVCtmlqMKotmiPyQW2
	 xNgx9zDKMcdpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73C6A404F5;
	Tue, 29 Dec 2026 20:56:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 49F5FD7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:56:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3BCF46068D
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:56:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u1m8mxNRp5rP for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 20:56:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2211D60687
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2211D60687
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:56:22 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 11FD01A1CA7;
 Tue, 29 Dec 2026 20:56:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DC016604CB;
 Tue, 29 Dec 2026 20:56:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6A0C911550051; Tue, 29 Dec 2026 21:56:08 +0100 (CET)
Date: Tue, 29 Dec 2026 21:56:05 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, aperez@igalia.com, fontaine.fabrice@gmail.com, 
 gregd72002@gmail.com, joseph.kogut@gmail.com, ju.o@free.fr,
 judge.packham@gmail.com
Message-ID: <azQeL92qjCoe-Xad@windsurf>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
 <20261205140310.2400263-4-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261205140310.2400263-4-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 04/11] package/libinput: bump to version
 1.32.0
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 03:03:02PM +0100, Thomas Devoogdt wrote:
> Release tag:
> https://gitlab.freedesktop.org/libinput/libinput/-/tags/1.32.0
> 
> Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
> ---
> v2: regenerated for 2027.02 release cycle.
> 
>  package/libinput/libinput.hash | 2 +-
>  package/libinput/libinput.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/libinput/libinput.hash b/package/libinput/libinput.hash
> index 4ea45ead4d5..64788cc1688 100644
> --- a/package/libinput/libinput.hash
> +++ b/package/libinput/libinput.hash
> @@ -1,5 +1,5 @@
>  # Locally computed
> -sha256  01414457befc3d1c68a328ebe01eacec8e7077a4ff08e181f5659daf9f50930e  libinput-1.31.3.tar.bz2
> +sha256  3a6065c07b118c08d0c7b7b85a265ecb050a8cfc91eeb360890d768a51b4cce9  libinput-1.32.0.tar.bz2

I don't get the same hash as you do:

ERROR: while checking hashes from package/libinput/libinput.hash
ERROR: libinput-1.32.0.tar.bz2 has wrong sha256 hash:
ERROR: expected: 3a6065c07b118c08d0c7b7b85a265ecb050a8cfc91eeb360890d768a51b4cce9
ERROR: got     : 7dd6c1ca964c86eb6810ccd6639cda634e68bdca43bf3afec39e94e942fac8d4
ERROR: Incomplete download, or man-in-the-middle (MITM) attack

Please don't delete the tarball you already have: keep it preciously
on the side, download the new tarball, and check the differences. We
will be able to see if upstream re-tagged the release, or something
like this.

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
