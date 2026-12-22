Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A03606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Art8xWJz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fXPdE2dd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9526880DF3;
	Tue, 22 Dec 2026 22:53:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IhNYyPDR00fd; Tue, 22 Dec 2026 22:53:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BD99580DAC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980023;
	b=eGxQJj3si+X7rCKq+GPlMPq+rrxiwYrMjqqMU1Ip8axsU32R/B8/9IwazpwXF1je41qT
	 oJxFWneL9g9MoD1NIf/1iHRwoakfcggiBrurBObspglZSl2W2Typ6fMyKrXiN++fohVkY
	 Am/NIQM7qcsH9HcD/wxNqCXiA2q7maIMkm+g4tGgmT6x6hGkiC2w1Zs0HPcclqZ5yMEDJ
	 SuPEc4zvvkOUbN1/qtSaUi1y90DOCzaT3fVlV7sM3vGYI5Q9gh+S4apwYyz1G/Syna+sS
	 hIZgl0Jvf5GXhQP/t1aHlRoZJNq+qHMr2gmh6yLXJmQlai8mD3tm/pTnVucjXFLTHYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980023;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=aFa5ZCGEQwOQHxF3L3SlKu5/wU2E0dMolahJvFh2kYU=;
	b=QyM9oNea9Zj7sPuDWIgsqIgXq8t62PGnc/r3HSOag2A9mdScsYPCwnU6rgyFJMqcyVLo
	 CnLueolCnvwYi5UACQ/0NQQgRdR15ZgAIy1UoeG4GXn9FY5qkgtOV1fYlsj8K/IyZ7TAz
	 97ysya3s1qMXfLNtYI6vrgt5JyAZ6xiU+M9t137j4WOmD5BjCQd263DnhJUMcWNAs2gPE
	 oWgef9E86AyOWsy4p8A4YjDfmt6t0g/uuXjYKjbBV2XMV6RFQWxr8jfzKOiR4X5Di6Fm/
	 9cp0WbdIOTVkmuBsl4luSMzlspi8/gJZo0F5VaxDts0HqLUW1GJcqySILd5a+a/X7mA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980023;
	bh=aFa5ZCGEQwOQHxF3L3SlKu5/wU2E0dMolahJvFh2kYU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Art8xWJziJNzvVb8liErOI1B5KillGL50O5ebLIxAT7mHFWxCtmIXZP/ZFDREYji1
	 LJbKnKIlPddIO+9CPp+eEsoRsHHvFhl77HYpIFZydEIHs17MTiMd3gAbaoVmmDuDjf
	 R1xKkUa6bR4/biVUHTfQ5XZn/lZFdeAPNj74xw+qM5cdgAUB/bHcSxSencKMKl7cxj
	 CTOqZgu25pRD4FusuUrnZ1h6XmzjkJb4JktvnZrwrXned6udXNPoFnY4TAM7UHV2sT
	 07GvzK5MU+RiGpOQaZcTRupHmdNY/WLqE7cMhCXoB5/os1SGds0R03Ic9aRzon99cp
	 q2h6Z+/wmgjtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD99580DAC;
	Tue, 22 Dec 2026 22:53:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 57F3330A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 49F21403F0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6AqdJnmN4miv for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 523BF403CE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fXPdE2dd
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 523BF403CE
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:40 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8jjxSCtkW4Wdg8jjxf52A; Tue, 22 Dec 2026 23:53:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980020; bh=ueEqwieL59BTVRbnVD0y6T6zzisqaYGcQxUbYz8Xz04=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=fXPdE2dd2S9VE5FjWCRK4+3bAhzDJdXBIWqlJY6CBLA+1/DdWU99MqqhBTbXQZceY
 8JVwBzbRk17pd4FxEoeOo92CT1MA4o7S3LOm81qqE2H17ydI+Dv5GuRtA/kxYwG6ZA
 KZR18GmMyIYibPyVoPnOCo+RzWXis22llevItiQ+3uzlmhd8KQryKpG0DplhIlajDQ
 MZ8Mu76+Kxb6T/jTVmszvYy8NAfVjeeHpc2/eZNmRoo+pG/l66k+RqVC07yn0nFIxX
 IKa0wZU9izFuSym8PBOyfJKHvsHxyn2WYa6Id2kf+EMtT5MGV6lfItF+SXOd7BHB83
 UO62//q4s8tzA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Sebastien LAVEZE <slaveze@smartandconnective.com>
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 23:53:39 +0100
Message-ID: <20261222225339.1490738-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260225124832.3969166-1-slaveze@smartandconnective.com>
References: <20260225124832.3969166-1-slaveze@smartandconnective.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKK32z7aIkabUS1kd+LG96LfN407o0GNKs60c21AGoqJUF3jxJGyi1TkaxbJxHdHc+fIHNNwj2s4thA4kEC9GOedQZiw/3i+bHLcAw5Ca5Sc55I0fWa0
 hw/BDa0oXGVP9+TgihULy+2YM/OMAeaZl1oleS0yPvnRvEIMBbubTPVSnPmDP8VNKFoSWzuzvVBRwNHMDw0Szwdl/+uekCLxr/EwvYQbprc+yCc2IVtVfW0c
 FZiGzFDl3aq1vkRdfvQAt+wbBv4xfK2Y1ZS1kfoKO54=
Subject: Re: [Buildroot] [PATCH] package/pkg-cargo: add HOST_* variables for
 target build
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastien,

On 25/02/2026, Sebastien Laveze wrote:
> Host-side build scripts (build.rs) using cc-rs resolve tools/flags through
> HOST_* before falling back to unprefixed variables. Without HOST_* set, they
> can incorrectly pick target compiler/flags and fail in mixed-bitness setups
> (e.g. 64-bit host with 32-bit target).

The idea looks right to me: pkg-cargo passes $(TARGET_CONFIGURE_OPTS),
so CC/CXX/AR... are the target tools, and anything cc-rs builds for
the host falls back to them.

I've build tested bat on top of current master (033496e3b6) with
bootlin-armv7-glibc (64-bit host, 32-bit target), with and without
the patch: it builds in both cases, and its -sys crates (libz-sys,
onig_sys, libgit2-sys) still use the target compiler, as cc-rs looks
up TARGET_*/CC_<target> for them. So no regression there, but I
couldn't reproduce the failure either: which package fails for you?
Please put it in the commit log, with the error, so that we can test
it.

One thing is missing, though: cc-rs also takes the flags with the
same lookup (CFLAGS_<target>, HOST_CFLAGS, then CFLAGS), so the host
compiler now gets the target CFLAGS/CXXFLAGS. TARGET_CFLAGS can have
target-only options, e.g. -mlongcalls on Xtensa or -mabi=spe on
PowerPC SPE (TARGET_ABI in package/Makefile.in), which the host gcc
doesn't know. So I'd add:

  	HOST_CFLAGS="$(HOST_CFLAGS)" \
  	HOST_CXXFLAGS="$(HOST_CXXFLAGS)" \

too.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
