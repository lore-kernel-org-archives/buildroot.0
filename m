Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5AD606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 15:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fKfFmHbs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA06440417;
	Mon, 28 Dec 2026 15:10:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xLDxpqk7vEBN; Mon, 28 Dec 2026 15:10:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0F9634041A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798470654;
	b=jUG2CWKU+gFJ56TGv29TE9yYVPTpHNaxsMhKeNFJDQW1JuXEfUw/XLdRthG05hGdsYDo
	 nj22LXvZG+qhnBEKhkGqmZaaJGcPfKB3Mue6NOrBeI1TJH/ebX3mct7OnaLgMVF36lFE/
	 ZLCPCw7027/oV3Hqre0DW7jp+tPpUj+x9UsR830XTnqeUKEDTxm2iwWuNM7okaTPSQx3N
	 JexOS2yiBm9CerwBK2BWKCIxwnHfXGy44yFNQnBOKWoZxXb+OKiB5ErHyGYxvaCTVa3Jp
	 EROk98T33tT4Ed3UIpULZzqu4o+7hu3EMb8pCmxMjOhqaZ1WMRBjTdKaZJDEYn+fseQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798470654;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=REeJ6NBuBePJBaOh2JJy+zhqnZegfUnAJlnVKqT/OzA=;
	b=k4Gc/7iEk7ijzK3jFUrxgTWoHlYtr6loyEkcXBTCA9z/6FLrb+h3XjE0VeE+Tj7uz01r
	 xXFqO1uD56ajYoBf7KxDFOLxuryXPY1qdDvqwUP+3lNa/vBf+zjNRH0qYzpw77OVHD5SD
	 5IPoYKi/dcPvS+22bhrQaoQuozZHttpPA1SoZE5NTghXBE1YeBoQ/oXTuRF1HaIs1tobm
	 UEXNTrbphite0bNrqt2povTkAeq+uzqkQcZsA+YWjepwAQ3wOFanX8QrcDunlRkqyc7wR
	 yOfJGLxxs2cCw/Gbc+5zvVDoq+XXCywIBoR4EEoR8Jb6e/3GfleWujyKmlzYhUYZ/Hg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798470654;
	bh=REeJ6NBuBePJBaOh2JJy+zhqnZegfUnAJlnVKqT/OzA=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=fKfFmHbsBmqalOCb1kqRNpr/IzT1gWR6ZUwPdKtiJSa/Opg95/lzaujwCfXIjqAhv
	 xPZk7mlJSurDXaIMVGTIguxg5dR2TTdCXOxyErndycIBWMDa46FeB9FPdglOe46wU2
	 4y5oJbJimarUpmVkVwMDHYe01i9G7ap4QFdAzbKvg4J3wM4Ntutu8C8ljk4/6Gnu0P
	 0uKdwDcWCmMrhZ9vTYEzJR/UKULOjlJRz0sI7GT6MUZyKGiV9SU2txJd9EreGX8kl8
	 RyjeRIZ01MtWFWYYisMfEHWpI0FrCgQVirF6vJDLqenLYmp5DQf3I1RD1QBKZfxyx6
	 6qvEJvbV1c7lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F9634041A;
	Mon, 28 Dec 2026 15:10:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 189653C4
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:10:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0A3E24041A
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cs0rpMi6e0f5 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 15:10:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 82AB340417
Received-SPF: Permerror (mailfrom) identity=mailfrom; client-ip=84.110.109.230;
 helo=mail.tkos.co.il; envelope-from=baruch@tkos.co.il; receiver=<UNKNOWN> 
Received: from mail.tkos.co.il (mail.tkos.co.il [84.110.109.230])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 82AB340417
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:10:48 +0000 (UTC)
Received: from tarshish.tkos.co.il (unknown [10.0.8.2])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by mail.tkos.co.il (Postfix) with ESMTPS id BBA9744041F;
 Mon, 28 Dec 2026 17:09:57 +0200 (IST)
To: buildroot@buildroot.org
Date: Mon, 28 Dec 2026 17:10:35 +0200
Message-ID: <dc481c244603afbe1043fa74a5efc82f3abc02c2.1798470635.git.baruch@tkos.co.il>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/openssh: update website link
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Baruch Siach via buildroot <buildroot@buildroot.org>
Reply-To: Baruch Siach <baruch@tkos.co.il>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,T_SPF_PERMERROR,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

openssh.com redirects to openssh.org. Update the link accordingly.

Signed-off-by: Baruch Siach <baruch@tkos.co.il>
---
 package/openssh/Config.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/openssh/Config.in b/package/openssh/Config.in
index 238372a76bb7..de46e2e73914 100644
--- a/package/openssh/Config.in
+++ b/package/openssh/Config.in
@@ -9,7 +9,7 @@ config BR2_PACKAGE_OPENSSH
 	  connectivity tools. The standard 'ssh', 'sshd', 'scp', and
 	  friends.
 
-	  http://www.openssh.com/
+	  https://www.openssh.org
 
 if BR2_PACKAGE_OPENSSH
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
