Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF00D606A320
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HH/1Eokb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A17D260B85;
	Thu, 24 Dec 2026 10:29:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0cxO4TJoXz1I; Thu, 24 Dec 2026 10:29:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5BB4A60B3E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798108166;
	b=GIGH0oBBhYqcOp/u8E5VExJgCaITrUt2jJZeCNopM22pi4T8VsKr/1b77zsdXK+63fCx
	 Pt83zORQy0LVQpkxBKCuJnLea4RmRkStvaU7qjrlv6Cp4cjl1ByHcjFC2oHerOD+dZcPJ
	 yFRjt9gT3TQiSan5AjjV8VwJvVE5SqOkQ+0RcM4C0We/vnQuJKLJj0HAGEiTsqwwVeSQs
	 j37nndLO0fJ+IT8GK/X92pkpFzEUrCYDmDgGXrIotiuiQ6kvz2xVQGcmzvFS4JKXUiMR/
	 eAtvUiGHFXm6X8squbiJs8Qfg6uO4SBUvT+jnd2h74HC8QOpXwEge1xIwXdEI4NlVJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798108166;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=7pN+MsWe5b1MBkHNtsX5JUxIVwDIY+CRKmJb6SlZpVo=;
	b=DM3peTKriW7a6Eksdsl5hfVkW4PZjv0P6sv/0OQc2gH8wJI+qS1MFoQlSc8jgHWkhR4N
	 BJydl/W/rJn2VJx3ciXits6N2BPGEpgXk/S+5cARtILafZzbCl6eAd+ZQHW5+M0+iXOC8
	 t30rBJvNBbJU33or9Eo/nBh+WOxCRHFbxjUCk3EOIZFwPPbv1HdGGT2ZeLq7qoFsagECn
	 sVBzKZvylfXdPME8GBT2Z4Yj9cXHYxUg0n7fuUnBqXL+Fhdjdu2UnCFsvGuELKGKhbF7Y
	 wENONeUg5wVx5GKljc/8p6PaRMRndfEZWSOYXtnGVAU8+4h2+UWJCkuvQTHtr60j2vQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798108166;
	bh=7pN+MsWe5b1MBkHNtsX5JUxIVwDIY+CRKmJb6SlZpVo=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=HH/1EokbnnGuEY4T4hXM1Zk3KbQ3tO7O28AoAyzeyCs4EAYtCNgBt1/5nXt1CjsXR
	 2+WU78yKTkCe5n7Nhfop0eyKBgBmx09EKGA/ByXgWz1895R6JeimINBpvxAjc4AbHE
	 rWzWxX6zGejgikLHCZrXGfNTMFnkW53dro09EBldpsxCbB/WJTXeG19mGF2Xo8KIWo
	 7eaQdB+9f+3PJYWqTsTfPlMwoyQzl+J1fTGTraNkRG7U7Asz6KIGGNKCYimMZz74br
	 R2U9FYni27JSx0aBR9tZ6css9XcBCYvM1sY94xw8GJV4UsbCSOcFhLTqIiuiWERbZB
	 43qgqD2QLyYng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5BB4A60B3E;
	Thu, 24 Dec 2026 10:29:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DB8AA75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:29:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CD31E402B0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:29:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5dxnXX8whj6J for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:29:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6ECBE4008F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6ECBE4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:29:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id DA6564E41A44
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:29:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A985E604ED;
 Thu, 24 Dec 2026 10:29:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A09BA103C0F75; Thu, 24 Dec 2026 11:29:20 +0100 (CET)
Date: Thu, 24 Dec 2026 11:29:18 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>, 
 buildroot@buildroot.org
Message-ID: <ayzz6oGloJCk5ASz@windsurf>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
 <0d852c221420bc7b987b3decadb829761dcbcb78.1798062664.git.giulio.benetti@benettiengineering.com>
 <ayzlrGartNqJ625g@windsurf> <ayzraDXnyIIVedWk@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ayzraDXnyIIVedWk@waldemar-brodkorb.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 02/10] package/tinyproxy: fix build with
 uClibc-ng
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 10:52:40AM +0100, Waldemar Brodkorb wrote:

> > You got some skeptical feedback from upstream on this one. And indeed,
> > it's odd for a uClibc header to expose some function prototypes under
> > certain conditions, without having the necessary type definitions
> > under the same conditions.
> > 
> > Even though including common.h everywhere would seem logical as well
> > regardless.
> 
> I couldn't reproduce the failure with latest uClibc-ng git.
> So it seems to be fixed.

Indeed, it was fixed by:

commit 63e630f4007b9cf5ebc491f557f4514b8f7836d0
Author: Yegor Yefremov <yegorslists@googlemail.com>
Date:   Wed Nov 4 00:07:15 2026 +0100

    unistd.h: declare copy_file_range() under __USE_GNU
    
    copy_file_range() is declared under "#ifdef _GNU_SOURCE", but off_t is
    only defined in unistd.h for __USE_XOPEN or __USE_XOPEN2K, which are
    set by <features.h> when it is first included.
    
    When a source file includes another libc header before defining
    _GNU_SOURCE, for example through an autoconf config.h, _GNU_SOURCE is
    defined by the time unistd.h is read, but __USE_XOPEN* are not, so the
    declaration uses an undefined type. This breaks tpm2-tss, which
    includes <stdlib.h>, then config.h and, through ftdi.h and usb.h,
    unistd.h:
    
      unistd.h:1166:30: error: unknown type name 'off_t'
       1166 | ssize_t copy_file_range(int, off_t *, int, off_t *, size_t, unsigned);
    
    Test __USE_GNU instead, as is done for the other GNU extensions and as
    glibc does.
    
    Assisted-by: Claude:claude-opus-5-5
    Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
