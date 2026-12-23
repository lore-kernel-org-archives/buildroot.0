Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6245B606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dH05GpBA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Ar/R/fWV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E76A40AB5;
	Wed, 23 Dec 2026 20:34:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uadIvqfx3gRk; Wed, 23 Dec 2026 20:34:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5D5D540B44
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798058092;
	b=GqVoXkkDo2dhHsyEf3zBXnLaizftIJHwBg31g0DnZZ+F9f5QWd//GSCi9hyxIBPHYQRs
	 c7oyt+IaiieVykuaKTrKchm5+EsrI52f3PRbrONJ94nmXr0uG3mWHTZe9Ze54n6Ru1Y0w
	 b2jwyN5sFyKeGHI7KfEAIuXC8Wt8aKQ+Z2zfAF+SBdfMYCrHk5/v+aONOZhWiidUyga3a
	 xh8L//EzBXutiCTiD0IgxXdjopwVWL++717klOYaoNpJc7ZDXhC3l12hiq1YPzHIw891j
	 GJF+M8DBwqySIURC2s1s3nfyvxweQ5gkEenTc9G5CghxEVIEBnMdU2uNLchagWcP88w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798058092;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5gbi/5PMop09zgU3sTuwxVjkZ9OKrOb9//3pB6NfG44=;
	b=NQ4n8ySyh4dADYqFtDgQ3UImADPKAnhbYDriqlQVD277gfQidQ6AukaTlQ9vbAKs4UYo
	 V+rdKKsZzJ2loPUOq/zU/vXsewyVWuICVM9GLmWDJp6VFdpmvNfee/THGbErIbBUPbBZe
	 u5jabtGyCiAiynXlAw2gW2gILHlVEu62p8vuFSxk6WxyKuerSEbL53vunMxGVrWMKOiSW
	 alBmzy3DqFBTl1KKpBWIZcR82YFqLo+5nxaVi559C93mBm2lqnx5cryHXTL1fee9qideJ
	 4amDMQoGy022Eomj7OuoXTfJKblhl+ZVYOubf8ZXmpJdzBAWeIwacaC9ZNqcC3uwmqQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798058092;
	bh=5gbi/5PMop09zgU3sTuwxVjkZ9OKrOb9//3pB6NfG44=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dH05GpBAPlb5ItS5Qil61zGHjBrDsRhXevLiedu/S3mAXnyD9dzAwPJkW6S9bTMl8
	 /cpBBYTNoamMUdVGGGJXRv4Tn0Wpc4kg9d6IjQJQfyu6tobeRnrp9GogNhCp3FlboI
	 jI7wBptZyNitizTWlAhML7NqlX90URfeSJfwmt10QfNi6IKb7WWfy4aAmult9ZIfg+
	 cKj7so4KoA8P+AoFyz+Z2yCX9WWIqEuqczo/2NUhQXuJ0/8a3S5X2h2AIw1ExuToP1
	 /Cr8Sw8rz7schyfpjwoMuz7PS1w7YQ42aTFi4Q6PB8ALixSdKib8MAAzRmywVC0TQI
	 iksk0rDNsjupQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5D5D540B44;
	Wed, 23 Dec 2026 20:34:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 28BA244E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 12EFA403DE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OuCdMZSVZDwT for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:34:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C5B89402F5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Ar/R/fWV
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C5B89402F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:44 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gT2oxpLaGkTaPgT2oxQe3J; Wed, 23 Dec 2026 21:34:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798058082; bh=CfFdJ4T17vrvkGx4CiflNGoHVQ9WJGZNr1ZqVkE/mAk=;
 h=From:To:Subject:Date:MIME-Version;
 b=Ar/R/fWVuaCCKRNyIPH3J9jOD9cqUTf9ZnKGHOeGGvZA1FNe5tGfoW6T7J3LCZC6r
 fJkC9LJo6kZ3lWNeBgZynJiHvXt52ISWSbmHgF0skt3BAF6hj3HO2XVLt7wB/EZY5V
 bHhHcd0gI7ll2SeIfFlH7RGr0KEEEpBLNRVQMcEU4eWiji1IuaeHf6kGVhXK9cYEIz
 KhXkdQdAJxLqcI7iUwWULVsGZ5SP9pTT65JY1cdA057fdhxBJ6v8SYVxFnCSu4w4Lu
 y5O65UWtYdEd63tvhahykMWhrCEBixH+SYmPVqi4Z8yfJDhtp1IeLr0aqA70iXahvd
 pmwelwtZPthkg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Fabrice Fontaine <fontaine.fabrice@gmail.com>,
 Thomas Perale <thomas.perale@mind.be>
Date: Wed, 23 Dec 2026 21:34:36 +0100
Message-ID: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDNxIBIEuchzMwf+mF+pQyXJPtQP8sTO1he0ymKzZhl9O9qPsy3mwkiv+xjDkKSXRekv+Y7PpZXthcBdNtXLNdHy6cDDo99ply9u9kDhNoadZL/WbeYH
 aUNlzLXe6bLS94mllci+Vh5zSriIA6GrwyWpxMnY3ieFrK0rGx2NLmKe7kWBG6rbXaoMj4H8ZpMDeZJwkEDglcLKaG2BCkoouLJT03TiS0TSCjrRH48wtOMx
 JTzbL5yo1hg9E66Oaar1rhj/23SzN7/XpnlhSJD70toyfWgcK0oqo8zC7MLqkKt/
Subject: [Buildroot] [PATCH 01/10] package/haproxy: fix build with -Og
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

The jump from HAProxy 2.6 to 3.4 brought in a newer bundled xxHash.
GCC cannot always inline XXH3_accumulate_scalar at -Og, which makes
the always_inline attribute a build error.

Disable the inline hints for this optimization level only.

Fixes:
https://autobuild.buildroot.org/results/f34ad6005acb57dcadb5cf8713768f3ae8532c2e

Fixes: 05021d4075ee ("package/haproxy: bump version to 3.4.4")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/haproxy/haproxy.mk | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/package/haproxy/haproxy.mk b/package/haproxy/haproxy.mk
index 417d862e03..8be6b0ee46 100644
--- a/package/haproxy/haproxy.mk
+++ b/package/haproxy/haproxy.mk
@@ -77,6 +77,11 @@ HAPROXY_MAKE_OPTS += ADDLIB="$(HAPROXY_LIBS)"
 
 HAPROXY_CFLAGS = $(TARGET_CFLAGS)
 
+# GCC cannot always inline the bundled xxHash functions at -Og.
+ifeq ($(BR2_OPTIMIZE_G),y)
+HAPROXY_CFLAGS += -DXXH_NO_INLINE_HINTS
+endif
+
 ifeq ($(BR2_TOOLCHAIN_HAS_GCC_BUG_90620),y)
 HAPROXY_CFLAGS += -O0
 endif
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
