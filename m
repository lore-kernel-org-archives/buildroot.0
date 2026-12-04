Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4E4606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 08:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=m5mlAcNc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=NFeMpRb8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D35898572B;
	Fri,  4 Dec 2026 08:29:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dQ_zgNO5LikR; Fri,  4 Dec 2026 08:29:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 17806854C3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796372942;
	b=suXcwHb4RrZOA044q3Lp/EC5rRMzQGonblBoL9Ib1mhWKg2C2KAo016YKmUSChDcAeGM
	 VW6BWKnN1vvnkBNmKKQixP2fYIFxY+4EPcqbjwMVTc0VuYh/Zv2BeCG8Hotu9QyJ6WRgG
	 5IyLR/it3ppQvWwiMqt+uUem+zgATDtT5pUZ61+qNK8S7X+QiOIcjDkG5wmi8wYZVPyeA
	 gVWYFzQEiq7Va+MgRzM1qugzwi4Tgn5+0cszSZU7bVqCdCENEipBQJ/DTOwqniLLckUc1
	 ZE/RAoA+AcKaEAxR1y/uxKOiwLWx34rezRy7if3blmvb/7LM0raT31m6v8C+NItSPmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796372942;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nvzHEsDzH/pWJKiBfQmdrjUpjdJ8LXn9Gdtb5uKmClw=;
	b=dfdZ85lNL+emBO5ReGFHoIBt36cTt2dJ9IqmzPce3hNcBVNHoRb8/NAcW4qFh7SYFDLq
	 C1nSOfrGLBogMJJoFApQXduGUk3dOGcmIiN0rzMWh5BezCcX7VuA/oN8mYjHZAQzI8f2d
	 G0KO/XEE2VIU/X1k74wDIZGr3xulTF/4AdNYksATWucxhajtJS8W4/AiVEjtRC8SyEKno
	 3IJg6AjbWkF3W3LnY6PVE+fXEYvOigRyNQE0y6Vjph+lvbxSE/VpCZaRWjCISXS7owDRb
	 U7mSgweD40cRuvprWFBeEL8qSZFryy//UVHWDv4/Hz7k8EpJgRXtomlAFzaz7gBgB+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=NFeMpRb8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796372942;
	bh=nvzHEsDzH/pWJKiBfQmdrjUpjdJ8LXn9Gdtb5uKmClw=;
	h=From:To:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m5mlAcNcMjsPsbeq8S2kHLi6nmrwH5V55y+fok7yqhA+gegCEbpPomzrXWwU4Ocmz
	 ZiBK6uj2KYFAbldi+ISz5896Go1X71+sGbFBwAVvsLQS+4pm6etvZg0lBKpmRWeAUY
	 +34ImQhm0n5BOTGx9p6PMQcJui3C9O602C7kcPr5+dwSzu48l6Ga7GSTiHt4QY3pIP
	 xPSzPPRsYB+E9y9e/5MZ13fd1Ii3rXK3xjJOGWjZHW1DiIyxz6KHsYc+nkWqDwkvRJ
	 r5anLzUAzHrhPm21sSaVFclzgSz+suV9tff13zfBWFDHapMKzrHJ1N1BwYiMHMXa+p
	 kLRLGfuaJ6kyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17806854C3;
	Fri,  4 Dec 2026 08:29:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CB7F325
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:29:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7E86C854C3
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:29:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YH24lcREuR_X for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 08:29:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CB2E685414
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=NFeMpRb8
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CB2E685414
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:28:59 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=NFeMpRb8jF9Ns9KU5q1Z6Ph2zLaAIMgLEH/GCYAM/+JTuUcHF8DzpQ/x1p2Cja/BQYSgTbtkOT6PWbHDj9v4qiAeEnuhhyje+qmMHLN/nkWWzmWmLlOWxT4xqSLWw/Z82cmnQsR+xC18W/QnpUB9FYI1fr6c34//iD703bxjg9ER7YnujQmrKNDhI3Lw9RuSxNjVeLmrWeheYya2t06uL/Wu6/U555u9kQNkQZ/ubGlFykFFfj47miLUym7LGvdzhqOuN9i6OAwVmvpia+LQKlee6yZgrzrAGP7Jy28gLSOGtkRCKrjMfmmXol9dIV1AMV5TaVtVpdaqGFj01h5mKA==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=ub+p29pmjFhJKa6nyaPEyO2+8CtgdHiD4BbMU8oPerA=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1004602443
 for <buildroot@buildroot.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 08:28:54 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZOez-000000092We-2sx9
 for buildroot@buildroot.org; Fri, 04 Dec 2026 09:28:53 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: buildroot@buildroot.org
In-Reply-To: <20261119184541.652770-1-peter@korsgaard.com> (Peter Korsgaard's
 message of "Thu, 19 Nov 2026 19:45:39 +0100")
References: <20261119184541.652770-1-peter@korsgaard.com>
Date: Fri, 04 Dec 2026 09:28:53 +0100
Message-ID: <87a4mlo3ei.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH-NEXT] Makefile: support config fragments for
 the Buildroot configuration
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Peter" == Peter Korsgaard <peter@korsgaard.com> writes:

 > We have had the merge_config.sh config fragments script for many years and
 > logic in the kconfig infrastructure to handle them, but so far no builtin
 > logic to use config fragments for the Buildroot configuration itself, so add
 > logic to apply config fragments from .config files stored under configs/,
 > similar to how it is done for the Linux kernel or U-Boot.

 > E.G. given a config fragment:

 >   cat debug.config
 >   BR2_PACKAGE_DROPBEAR=y

 > Then running:

 >   make raspberrypi_defconfig debug.config

 > Would configure Buildroot for the Raspberry Pi and then apply the config
 > fragment in debug.config on top to enable dropbear.

 > Add logic similar to what we have for defconfigs to look for config
 > fragments in Buildroot and any br2-external trees and also add a "make
 > list-fragments" make target, similar to how we have "make list-defconfigs"
 > for listing the available fragments and mention it in the manual.

 > Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

2 weeks without any objections - So committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
