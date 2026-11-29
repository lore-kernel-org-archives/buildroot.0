Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF6B606A31C
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 21:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QgsHnsMs;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=LWsvGdyP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F656605FF;
	Sun, 29 Nov 2026 21:42:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Sb6HWuNIhsw; Sun, 29 Nov 2026 21:42:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 08B0560604
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795988554;
	b=kV7ipQGHtbZIKX+J2JKomGKDKPdafcqTjC6o6Yrbgwm7bqDW3tOW0vJySJnwivkqTdic
	 7yhHC54If15wm5/XaffJafdU36hcR5qgIFG+Phj54bwajjlrYIXeeoT6Zg6d/A8PLT7nJ
	 1pgAMdL61X+jSCNsuU0rL+sgW5RunPajCf9j7JDf9ox46/1BTQ4zSp6UMdr0o8/ZVu/aS
	 jLqwi/4HxA/WofZgby4xSkXiRGXC3eA4yiqtDW3a/T345uUMDLMAakqgE75M75hAm2Zpa
	 axjSagklTqOoGJyou47Rvc75+69hG54+karcXlfgKXUy+8lHqtYiONSC1HumIRmFzOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795988554;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=33+XiHRJuW+Vv30rbpYMCq6AaCAHjheFzVohfG9952E=;
	b=kFPKP/W+HvzyldOnOaaThWmRrclYX54M85tNzzitcZv2HhfSiU18zJME91K9b7c8Kj6y
	 wGrnEU8u7ZLXobZqfWflztsHCSKh/j/96a8Y2+/UErCz15QLKFdqcYq3SxsjrdiU9VX2S
	 BGMhthB/QXrp7XQLRI5rTqhqaUGlIBzxrJYy+ENQHxP+/Tot7CQXKLW6Gc32i1xnVpBkr
	 bE+lKXzgTKQMXiPtiAxwXgAiE/4V4Pj9F9wXpozMHlMK0/6UkABsGoPTTuMKgC4IKq+Zc
	 nc80dGhyvXN72HymAGxy5v5TWHSmdUm4gBfsUb8aHS0Yk0w+BjxybsKTnn/SbnnJ7Rw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795988554;
	bh=33+XiHRJuW+Vv30rbpYMCq6AaCAHjheFzVohfG9952E=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QgsHnsMs9pkGqbbGcnjMXHNLUw+t4nsJ8IGKJbFAIR+HJyAXG2S0qEuHElC/TBKLU
	 r6BMnBdBjNVtJKvPlmjRLl7DfpSRCbY3+6dwEJBoDmbT29oP7/3oVaktM0qnu1zt0Y
	 rwGKOhlijfJLc5/wNimYzrhsV9bKOZ3ZIoHi3GN0oE0iPBqQR0qvvdulxRWXz1Eqef
	 1nCplfxA7v2qPrIjAIBtfTZcsCXtQdKdfTgPUnfIZPBrC5943QIcAIAgDE4ioGxTVk
	 E2KaxWfQBJvPf3UWHHJfXhNt8ottqaG7GRdEuwECQO7EMo+w55qjKyrK4cgdIdDb1I
	 YI7B5CjK7JhHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 08B0560604;
	Sun, 29 Nov 2026 21:42:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B777D2BD
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 21:42:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A15C040095
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 21:42:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rVwDWjwFx19e for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 21:42:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A20574007E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=LWsvGdyP
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A20574007E
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 21:42:29 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=LWsvGdyPszBj6tOTz+h5PIpZFP7143/A7kjT9TdFhnC6xbDHUFQKeeTBmtqA3+0canabgYp9rCuuovfa4vr0DNT5A2cAk5RHpg9Crb0JMNonl11GzZJDkhQ2O430xV0cXdG+lG57G9Oovmlh561WZrvQWAZTD9RhzBoGPlHvQKNtwjvIbBlZvtPLHtavEzKp8UcsQQUy1ehI57T8YzUhVu7O+gtxpD0zE8+ozQKhimdC8f0sPZpns/tEc87xj+Q2gOL09CArx4j6X1s2UwRDh2tuy2cxVYD6Rp54B2/1Y5m7LOBLtynPu/C21Em1dSQJQGyhZCdqk84YhpDl4gVwIA==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=TRT8s1XqNB0wiNl4iVn6Jh3j1epBY+Pk7pX5PXUYysE=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -830421570; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 29 Nov 2026 21:42:23 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xXmf8-00000002EWK-2u0S;
 Sun, 29 Nov 2026 22:42:22 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Fiona Klute <fiona.klute@gmx.de>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 buildroot@buildroot.org,  Bernd Kuhls <bernd@kuhls.net>,  Eric Le Bihan
 <eric.le.bihan.dev@free.fr>,  linux-amarula@amarulasolutions.com
In-Reply-To: <e0d08786-2e55-429e-b881-af0e2d381bdb@gmx.de> (Fiona Klute's
 message of "Sun, 29 Nov 2026 21:08:42 +0100")
References: <20261126192612.1598984-1-dario.binacchi@amarulasolutions.com>
 <8733smirz0.fsf@dell.be.48ers.dk>
 <72837f10-3399-4e96-9ac9-f428b4b7cf0d@gmx.de>
 <87y0aeh1gm.fsf@dell.be.48ers.dk>
 <e0d08786-2e55-429e-b881-af0e2d381bdb@gmx.de>
Date: Sun, 29 Nov 2026 22:42:22 +0100
Message-ID: <871p835n7l.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2] package/eudev: S10udevd: wait for udevd
 before triggering events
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Fiona" == Fiona Klute <fiona.klute@gmx.de> writes:

Hi,

 >> True. Is there any uses for having more than 1 udevd on a system?

 > I can't think of one, maybe if someone is doing something really weird
 > with containers.

 > Are you suggesting in that case we should run udevd without a PID
 > file? I wouldn't like losing that tracking, but also I don't know if
 > it'd solve the problem (that is, whether the starting process only
 > exits once the forked one is ready).

Well, that is what we had before you reworked the script in commit
41258a8194, no?

So maybe the rework to use start-stop-daemon wasn't worth the extra
complexity after all?

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
