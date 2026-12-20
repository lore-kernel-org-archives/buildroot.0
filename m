Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6E6606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 03:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U85Kov6j
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE53A81237;
	Sun, 20 Dec 2026 03:23:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QnG4rATf-CS6; Sun, 20 Dec 2026 03:23:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1DF498124D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797736986;
	b=ssexP+gb8yDMJa4Rlvk7WRSrkB6/1lOlvBY7Hk8YBIG7nq6xLwu9p44T+V8hqc/qiaxw
	 DrdZKrqxiU3K2LJ9RPi4+Q/K+jXTFy9UUnPbXDhRhHH58JFHcASac/P+hXmqXQh/Y84YV
	 v5NgfIpsaPc3/sCUuBKCRvbixZJvxr5FzR5UkzjXsIlFdQF+BH55qPsO9hPbgxd5Uif4v
	 fxnwN9UCdE0mdPuuBhF8smshvwRZTdys/pWLvtH5vzYbRM4CebrApxm1XchUdATI6Unk5
	 hpkrvigMx/z/lRJ5bKI87Yr+kn0FsHsjt+4dLdKbZOp9Vzj7956e3aqfV1Oqeo3s4zg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797736986;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=UnuFYyyMRA1nrOgNuCSN6t5kr3OqPo++nQs05V/4a9g=;
	b=k5AnhdmrXBi93oFgAGq/3ZGpmb5V4GZ5uQgEK1wUt9nUCGZOYpdhTn89tBLCKyY6NkRO
	 k+Hsxgm6FTNj2sbGvx7izKWICLoaHzlrZEuJdLDSWga0duz1XWiEHDW4dPiVSqvIeCrs5
	 1iMicjda3i0FPx+MhYtUfG6UuWjtCcf9Uqtk7wjX4eOUD+FZmCkdXBIB33qxeSc+eDO7q
	 AYNYnnEanApylKf6g+tb1EAUO9NrKfUJ70qRGr7WR2vTuP+0XBmLu10dhqaxqCzTvNvbF
	 yvOBgeMqNOP133jwUbLgf6hmzDbFpARaKFKYrUuvG2k91uhw3ciJXfeOg9l3SBDAJ7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797736986;
	bh=UnuFYyyMRA1nrOgNuCSN6t5kr3OqPo++nQs05V/4a9g=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=U85Kov6jdezkv8iHHPE2tnKvJo2AemxIxZB1qitOAho6bJ758SLxHUUSJaL4nPBw1
	 SYhdJPBnkpLHveZtR62GQ3zyYvg23r/tvrbuIffP7QIShJrL4ZghFS3v4hecONTTYy
	 foGkhjugNTXJI4AExA1XOw/Wm+3Z/bPx2c921gBvQgf4BRr6pk7rNeK4aMdx0KDZU/
	 mQAiY6j/zs/7Ii3ylFe1a6ic1HwDOBK0mlhHIgeaXiLgEYkE9WEuXCwqWI68Et/Z5t
	 5JFW0Az++hrO8tOCFHG9OwQ4qIqOW9yIScZR8wG0CvytxEEbw8cb933Ie8+XjeEvUS
	 kI5wAwp+mCxxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1DF498124D;
	Sun, 20 Dec 2026 03:23:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E4B426C
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 03:23:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D61794008C
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 03:23:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ts3TBnmffgLu for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 03:23:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A8CCB40073
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A8CCB40073
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 03:23:03 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id E4E622C85103;
 Sun, 20 Dec 2026 04:23:00 +0100 (CET)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Joseph Kogut <joseph.kogut@gmail.com>
Date: Sun, 20 Dec 2026 04:22:48 +0100
Message-ID: <20261220032249.299496-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <a88d828c080f83e1626cb5656d5426ae9e967a2d.1797694348.git.giulio.benetti@benettiengineering.com>
References: <a88d828c080f83e1626cb5656d5426ae9e967a2d.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 06/15] package/llama-cpp: fix build
 without tools
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 16:32, Giulio Benetti wrote:
> The unified llama binary is built by default, but it needs libraries
> that are only built with the tools, so without them the build fails:
>
> app/llama.cpp:1:10: fatal error: build-info.h: No such file or directory
>
> Build it only when BR2_PACKAGE_LLAMA_CPP_TOOLS is enabled.
>
> Fixes:
> https://autobuild.buildroot.org/results/176/1760eb85232f59243694663fefdc16b1efa584f3/
>
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks! I added a mention of the new llama binary[1] to
the tools help text. I also rephrased the commit message a bit to focus
on what broke when for buildroot.

I encountered another build error while testing this. The embedded
UI cannot be fetched correctly during the build (and really shouldn't).
I look into sending a fix for that.

Best,
Marcus

[1] Arch and debian both just disable the app option completely and
don't ship the llama binary. It's ~40kb on the target for an
optional/redundant cli interface... probably not worth caring about for
buildroot for this package which is big anyway.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
