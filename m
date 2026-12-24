Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE52606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ecWVT7fN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=laZR28UI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB53360B1A;
	Thu, 24 Dec 2026 00:05:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YCOsO-EZITZy; Thu, 24 Dec 2026 00:05:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DE73560B59
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070754;
	b=llgNxqZMZJhT1pU6nuyiCpZEwxS4RrbQitfWJ2Ir6+m8DwesSCrUFtYfMgU+KbsdB+cN
	 TOGlBcgjXrWOkGQ6npLGhYhU5gQk9durGxtZhl32f4WP1qzr4GTtSQFB1eEHCsksBjpMS
	 al1MrCiZ7jmXq7HkpCT0QhT21o6VaguQ0SZIlPnrNh6HbXokl4D9j13e1TWuziKUroRux
	 cdnHqsTqxZOLt3wWkOoJRluFm+dKXVSz86DDbefPoPLrDACNqAyAhSA5SNlkPS8jNaJSm
	 AwBpLkniz5AMCI5z7JCUEWj4TPGFR7EdIQDkCGXnbtoQQke4LdhDdVD9G6WgfrTcIVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070754;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=XdW2y1n/LvfjgZ3j9DMQkfbZvalyOBVW6e5up5fGf2Q=;
	b=Zhalk1fI0Tx1oFAEkjxjX0XdYVx8CuCkyciVbUpVArhSicHMVH4WxM90AOCJVpHQZhb9
	 8vLTwc9EdOHK8XOdMeu+IRyt9gPRH2zXXBbENo+bjZ5yS+iJsUnrmQ8xqs2m929D0jopA
	 ZrTkbNAaX8jHrAIImHBK7AepudmqNDvl/17EBCxcmHwErv+PjXoZud/eZ0JKcxwH0/wlk
	 Zw471e9DysbWxenuiAdfw68dH+/kWyVrtu6TH8fRzkHgDcJ9Vw+y9p4eHhEwDRQjo/JZV
	 vNWfHNcCtWUe97bRgjtB4LXy5mfLaFx/zBQOJ/G3YQBb5fM97WVs/5bPKtKnY9pvmYg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070753;
	bh=XdW2y1n/LvfjgZ3j9DMQkfbZvalyOBVW6e5up5fGf2Q=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ecWVT7fN//VGVa1DX7SDTklBhTkBrKFbVaYv37n43eRBAyIKwGwO3BP3Re2/Yi3KH
	 APjDIN36kxxKe/l4/k2fkF8cOOM8wbSKyS9G8FHNC6jLu563F4TyKc5RLY9E35M/kw
	 q2xQVJWx73XjeQnjB0Rat76UDdhtCNC1r88udhqaZV87d8pKLDG7LXDi7MYXN5Ovjm
	 qkWOzq+TrjLdF3LRs55FG1aaco8QEYLzIlPCiBrnSgTkOU6BCMMQZysc+Jy5WFLZPs
	 p4Gq2zrYV/lMiYNAYeAyMCUWuwbqaSB9Feo1au9LhO4BLFMKRhEw2c2lBbuOEg9cpN
	 6Lqb0/apsFLxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE73560B59;
	Thu, 24 Dec 2026 00:05:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C9A91A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F285481006
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T7GxA3MdzJ2z for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:05:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EECE781005
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=laZR28UI
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EECE781005
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:51 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWL9xqBNJkTaPgWL9xQvGJ; Thu, 24 Dec 2026 01:05:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070751; bh=v5VEnK4V2QSqVEcTFrg1jugUP/4KWWZqMvcOmTDsG18=;
 h=From:To:Subject:Date:MIME-Version;
 b=laZR28UINCCo6djokU+c9F0FkJT4dNnl84/g4VT7eLeaFsD1T0cbboXPhwX9oQSCe
 WbeZ4zqvNNDo21vXkb0hZskhUdynHg2huQBE4GZSuKBdsRBOcZBl4xG4Jml52LW+YC
 CF8YE0r0Qqymazmbow/iPdHxsENbTdmupmXrxQNR1lgaJ+6zTA6ozHVvsyxGI+ShUX
 zSM59dRP0IeKYThjLNWto33XweFBMmZc+LGVBbKw5eQwsNTC4EUXYprOJGdS9lWR7V
 OCF3rzPOCFLAbLMWdqS4uBxKF+1g+W6QOGeAV7BlYTV2uEu2Fqr8rDAwdFqISo4U30
 0I1EqWMFZ9foA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 01:05:41 +0100
Message-ID: <4a10bb8555583d5b077fdf4aac97cbe2d58fcef3.1798070684.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
References: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPQvLf7UDEog9IQI4Ds2RqFgmoebr7k/bcXugsxfWlS3gdDgpy0v8WEYQP3Z6XMCteREjbrGKsbdRus07+MRBNWtloTF2n3hFAJXGsFJnjVnDhS/8168
 947A4yyfV2H4twgqMLebMzpSvLHLxdJG0fxul9dO8K+gnyepQ7yt+XAYMcey32L2Q2PMlJqyzRB9qcXI/2AN28Qg3thztmiANaWFhtX3IE0yscMpn9wopHdy
Subject: [Buildroot] [PATCH 06/10] package/speex: disable ARM assembly at -O0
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both ARM4 and ARM5E use the inline assembly in ltp_arm4.h for
inner_prod(). GCC 15 runs out of registers when compiling it for Thumb-2
without optimization.

Use the generic implementation when BR2_OPTIMIZE_0 is selected.

Fixes:
https://autobuild.buildroot.org/results/6b2dd4320045cc3225c86cafb96ef50c4a25a3c4

Fixes: 41f6b79ff746 ("added more debugging options for packages")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/speex/Config.in | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/package/speex/Config.in b/package/speex/Config.in
index 134e6e4b35..ff652b798e 100644
--- a/package/speex/Config.in
+++ b/package/speex/Config.in
@@ -8,7 +8,9 @@ config BR2_PACKAGE_SPEEX
 
 	  http://www.speex.org/
 
-if BR2_PACKAGE_SPEEX
+# Both ARM implementations use inner_prod() from ltp_arm4.h, which
+# runs out of registers without optimization.
+if BR2_PACKAGE_SPEEX && !BR2_OPTIMIZE_0
 
 config BR2_PACKAGE_SPEEX_ARM4
 	bool
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
