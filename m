Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA184606A327
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 13:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=J6tWQ9Pz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A1DAA40B9B;
	Fri, 11 Dec 2026 13:39:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VjJ-ozDBxaHo; Fri, 11 Dec 2026 13:39:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7A86540B71
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996396;
	b=rVxzE5zDY5C+rcvb0YnH4KklkWaBrl1JQJAld4wC8ynIYrIekyX6NnlDYVC4sV0DUTy7
	 THPmiG0JSeHSR7wzu5NpEqhMpg9zXQC+ulT6LlNWDgpgKw7VnLSThYCdSFs1eau2l47yK
	 RlSgCeaIsm4y9ph1JmyCElQ/VJPwKsb9sKrqEMtKez1TRGEqOKWT072zGMC5bahGBK8xq
	 5PZF0YaaoZX4PEEF/ACyPjfT+HNn3r6eClDJ7C1wYS8w0w1dowrLzVZzd5iziw0+sK2ON
	 nCznTNmgsoJjlDRcoFtRfNr0dY4LubcYWS+ZhNtZCx1159Wk+2P9L2ab2aK4vk+/ywQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996396;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=YkU4Uwow0D1pKdq7BOmWMrGBIgJpD3HKvJj5oB8i6d8=;
	b=d2spj+dnBA7BA9UXZREIueyY4+I4nSbZWKVj5hzlBGWjp6SuGKcWKaV/1h2mY2osI8cb
	 EQj+HVegH7PRGuEwtVzP4ocDlu8sE7G2/2b0me3I+BBfQczcUVYAJS41RH/Hm1fPCI3+8
	 IqNQm3lbE2xQnoFvVgENJ6FkfNyQte1hYfiy5f3lcHnzTKn+sWTqZdUxdsZwSr66JtjdM
	 0WZlktvOPfwK4zt9bTDJEQZw6O6NKY1IL5s6xbidxwkenXtn/PwkNHy1N5WB2XcpT1swZ
	 6RxskO7ntm/8uHrq9VUy0vXmmY57o91unEOt8q7s/7WLviY8rKFTp+v9CROPA2xzLmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796996396;
	bh=YkU4Uwow0D1pKdq7BOmWMrGBIgJpD3HKvJj5oB8i6d8=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=J6tWQ9PzyKKC+TkDC97WuZEXkjDwRumWO7VeAmKUYTd5hPXriRl/LWK3rQJ6R8ZUS
	 IPH13oQFliVRNKCJfhHpc1ETZXG64MsgMCeCWjO/z724f3r/QDoqs0NHRE3RMB7C8c
	 RFmd88q/s/zVnP71KzhK+9A/IOrzC/glZq9uibNT+HzAkkxctAdKJkBKSmpanXu1WA
	 DVhtUJMeit2ruq3NWR6fleXvnZEci3vsP/Yx5VOy9L6krAT6pr/ZzGM2DsZIIE1Q5C
	 yyJO2yaxUletAu80Gy3mi/0fN6238x9JLoHV8wdFpc9Mw5xsoGzJtV+JxKnIDdDnaF
	 ukGv7dJ9BfOag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A86540B71;
	Fri, 11 Dec 2026 13:39:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8135C325
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6745D60A9F
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B79Yr-fzBFvM for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 13:39:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C492E60623
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mwalle@kernel.org; receiver=<UNKNOWN> 
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C492E60623
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8729E60F9B;
 Fri, 11 Dec 2026 13:39:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8A5A1F00A04;
 Fri, 11 Dec 2026 13:39:49 +0000 (UTC)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 14:39:25 +0100
Message-ID: <20261211133936.3760767-3-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211133936.3760767-1-mwalle@kernel.org>
References: <20261211133936.3760767-1-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v1 2/9] .mailmap: add entry for Michael Walle
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Walle via buildroot <buildroot@buildroot.org>
Reply-To: Michael Walle <mwalle@kernel.org>
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>, Michael Walle <mwalle@kernel.org>,
 Arnout Vandecappelle <arnout@rnout.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Map my old email address to the new one.

Signed-off-by: Michael Walle <mwalle@kernel.org>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index bda50ce6c6..b746bce0c7 100644
--- a/.mailmap
+++ b/.mailmap
@@ -1 +1,2 @@
 Markus Mayer <markus.mayer@broadcom.com> <mmayer@broadcom.com>
+Michael Walle <mwalle@kernel.org> <michael@walle.cc>
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
