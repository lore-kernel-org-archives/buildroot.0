Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8747B606A336
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Nih7Yqqw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54FCB6078F;
	Tue, 22 Dec 2026 22:53:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a1ScHO3sT4wS; Tue, 22 Dec 2026 22:53:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7394E608F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797979999;
	b=R3Fe17q7sVmoxhb7yI/32+sAFhF/yquHi5xvtrix9VvBHWaQNjnpZGkQ3lsTFIzjvBqQ
	 wvL+hM781h6xtyGiCPGRnt8U6XqFiecNGd49TGBw0W1ZKStHtH8rOzYWHHGFh1jEC0JG5
	 G7HYz7nWhXZqJF5p/9PSV6nY5Zig6oOXghHmbkz+eW9f/RnZL+qHBOcQwQEFirMEBVb5z
	 SmECZNqy5RnrTXVh0/G2jvsLkXyaGo9e/KBSxl7OaLSDgw1+TCl+spTnyBE5rUeOrZcB0
	 9sFB7TxWbIexIYgDWwhTmtrzOFFzNy/ZVXj9zDX6KfzZHyyyc5nMWcoHDU+X197+3oQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797979999;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Z/avGUtU0syXv/9qjTDeQKfzdJbGmH9BDuANMO/mxS4=;
	b=cYqvIY695oAngjR77Xp8Cu4HFGS7Y2MyQpn/aUZR/d4zXR4zvxl+RPXGbu0qXHOk7YSa
	 /HhlyoFdLuQCYFhtTnsujL1oNVKW90cOvEOX9F1v0SzTHpvNWSShM1xm7NzNqQ/jGuB4h
	 sW9k0e6D8/UdGp1hzfFBkceGXRXt/UTWFU+gn0hFjJYLC4Ua3/HQwBYO8XgWhdiX/7T9X
	 70VIhlKBJoOW6FAIerb9OIjB9xg7KDahtKjACeiUvn8rcjx6JX6kV9h1yIw82+RjQxu8Q
	 pDlvllQa/BSBZr6FB1DKpB+qH574oOnTVv4IduvjrT8AGSQ1Tjxd07U9mbsfv2R8Htw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797979999;
	bh=Z/avGUtU0syXv/9qjTDeQKfzdJbGmH9BDuANMO/mxS4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Nih7YqqwlG1kEtm4PI4Hj7WUXqrH9ivV325mC1U3rBh3ve+Ktqfh6GYytqigFCr+s
	 K+uGIRA7By1mIZWUkN8fPt7xmWh8yT7lfFOUPbO8D2vxysx3e6F9wTyBg4PyIJ0Wnn
	 WOhAlfbF7awmpaD0Z2hUfxawq3cIC7y0erKeNBfhovN25lO3PQbLX/yOT/rAf7PDfI
	 lDl3plCUF+YCcoXT/7fsUVF7qkzzvj4fOvphhlO6P4RJ9bBVcMGxJOAMgIxzF00NYY
	 meaMsXUcwKuLMaGDTXHy+iqtOAOhyMDBdEh/I0TkjyQxXnwFNbq6vuacQzA0hIpIud
	 RQBqd5fVU0Jug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7394E608F0;
	Tue, 22 Dec 2026 22:53:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 421ED352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AEF8A608F0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BS0XO82j5LcP for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B55376078F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B55376078F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:13 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id A1B904E41A0C;
 Tue, 22 Dec 2026 22:53:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 65F38602E5;
 Tue, 22 Dec 2026 22:53:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E5CBD103C114D; Tue, 22 Dec 2026 23:53:09 +0100 (CET)
Date: Tue, 22 Dec 2026 23:53:08 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Joris Lijssens <joris.lijssens@gmail.com>
Message-ID: <ayr_T6Ox_jlphvQ-@windsurf>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
 <ba642982048a5afbff55bd98ffb200c3d776de37.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ba642982048a5afbff55bd98ffb200c3d776de37.1797694348.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 09/15] package/emlog: fix build with
 Linux >= 7.1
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

On Sat, Dec 19, 2026 at 04:32:40PM +0100, Giulio Benetti wrote:
> Since Linux commit 0b2600f81cef ("treewide: change inode->i_ino from
> unsigned long to u64") printing i_ino with %ld fails to build:
> 
> emlog.c:216:16: error: format '%ld' expects argument of type 'long int', but argument 4 has type 'u64' {aka 'long long unsigned int'} [-Werror=format=]
> 
> Add a patch to handle the inode numbers as u64.
> 
> Fixes:
> https://autobuild.buildroot.org/results/400/400a23e7c9fc012a60355aa0b65f86f0a6cd975b/
> 
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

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
