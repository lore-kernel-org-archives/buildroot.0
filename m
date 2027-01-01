Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2903606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 16:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KlLgNzQ8;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=n621.de header.i=@n621.de header.a=rsa-sha256 header.s=dkim header.b=sIN/SlAH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED6BB80C0F;
	Fri,  1 Jan 2027 16:08:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0tPUYLtCyPJh; Fri,  1 Jan 2027 16:08:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0E580808AD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798819707;
	b=ZioscoE5ypn3ARqe3d5t9eWa0h+bolMMmZSlVqqt9H71ZP6nNbZj4HekSvABEviB4U3C
	 DafQ2n2nahVi7fJsVTMKJIgQXPkUijlNFX3aHoUjV5Z3Y8xFXoPHn/UrHZqdgRivhGP2/
	 6jgXnNF3J1s7LQXVY97I5fbaV6RjmzlB2F5c0bMJekXPsgirzTOoVmSBheuNVZL5s35to
	 NlUfbkTrqTPNRbC4RggIJ/Ibp56ZFCYGCdTuhzHH3YXRdFE8J8ZoP7MJYk0LqYTYDW9S9
	 NNIqLvtIuVPaAiC8WF4RtV5MaSHkoQa9cuTA6BeRe7GgSrEEnQ/8SF/hIjCtZZZvkKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798819707;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=M69RFDOOdbeE2EQueJN5prhFj4bf9svS2WcAM4ouwFM=;
	b=W3QzC6VXx4/j5v7mP0xtwkGJ6HCuamtD2uxsLdBrnwd+0Wd3MqCgSL+3R6P/IsJ9SWju
	 9TmIMTg/VD5sirQoH3kVz1OM3AgxDTUoyJRPTxU1NhRDeJOIYnUfys2wtVOrUhAS6TU2p
	 NxT8pNq0dUuZUI8L12iWb0U7iSZS+w+nfwem/9Jr2CVeNHzOORu3F0Wo93w81ubz9VBAF
	 rHsRu3pYAXXvGt3395xpS/lLJE41MSHMvPpbn0DeDkDRGw7IhLPj7lVjzp5d/R1G7XeBK
	 8xpGg6lUGPd+9KdNMFsEFLMbfhI44bEWsC7Fe3SgVbzA+O9MgrR+n+ko8M+JSfgrLMQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798819707;
	bh=M69RFDOOdbeE2EQueJN5prhFj4bf9svS2WcAM4ouwFM=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KlLgNzQ8T6wS6voD6JBMMJe71aK1t6OTWfamsJVIZ47r19TfJQb2YUrxZ78S6uq63
	 nGu888QgArbYBOh0Or1xfAgvy+Uj7dkME5DkfkO/E82GDoZ4H8LZ60sjBqSlwgLkQV
	 A/mFGoDMXX0E2YOwyytBHBNQQ6E5p+F/nd0Zdz8qOb2yop5sYDhvXANVxsG7Ze2GNx
	 jLF/lAk+NZ8o+R+YiuymTzrjENvu6DXr67bnRDIkjgSttjsonUt7w8dTgzDkbjo5NK
	 DlTFHdqASWAOJXal7XKC/L2aEDrep/K3SQxmvLu336bR10qKwSR/6YcTvHIRdqQZQC
	 KcCcHKG68oSKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E580808AD;
	Fri,  1 Jan 2027 16:08:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 12520D7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:08:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E9FEC60882
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:08:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ix-s8uklWExu for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 16:08:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A5CD3606A7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=136.243.2.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=136.243.2.102;
 helo=nyx.n621.de; envelope-from=fl@n621.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=n621.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=n621.de header.i=@n621.de header.a=rsa-sha256
 header.s=dkim header.b=sIN/SlAH
Received: from nyx.n621.de (v4gw.hekate.n621.de [136.243.2.102])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A5CD3606A7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:08:24 +0000 (UTC)
Received: from eos.home.n621.de (localhost [127.0.0.1])
 by nyx.n621.de (Postfix) with ESMTP id 796D5E0016F;
 Fri, 01 Jan 2027 17:08:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=n621.de; s=dkim;
 t=1798819700;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=8LvRkY0vX0gyZ8IXsuxhKWV+EgkAfY+HmhGaNQ/qXTM=;
 b=sIN/SlAHkjz456dArn9RiPJlTi8illpV76mdgaum1uUstPPOFywkQG7cXWQW9n8w/fqmtD
 l1nr51B7lBUA2z2nXTcxNSP/2FfLPehNnqiF7IBGxEd8+aMjJFMy8mP0OG7ep8P96GKmMg
 1Ke7nS1UvDNuhrJqJN1T2Ck4VPQy5oY=
From: Florian Larysch <fl@n621.de>
To: buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Florian Larysch <fl@n621.de>
Date: Fri,  1 Jan 2027 17:07:46 +0100
Message-ID: <20270101160818.13052-1-fl@n621.de>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] Config.in: weaken BR2_GOPROXY dependency to
 fix host builds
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit f14e138f6f ("package/pkg-golang.mk: make GOPROXY configurable")
introduced BR2_GOPROXY to make the Go module proxy used in the package
download step configurable.

However, when building a host package on a host architecture supported
by Go (i.e. BR2_PACKAGE_HOST_GO_HOST_ARCH_SUPPORTS=y) as part of a build
for a target that isn't (like microblazeel), the dependency on
BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS means that BR2_GOPROXY is unset
(and thus GOPROXY becomes ""), which results in the "go mod vendor" step
failing with "GOPROXY list is not the empty string, but contains no
entries".

Fix this by weakening the dependency to HOST_ARCH_SUPPORTS (which is
implied by TARGET_ARCH_SUPPORTS).

Fixes: https://autobuild.buildroot.org/results/d3fa70e61d7d5ffa16e415a0b37aa547472481f2
Signed-off-by: Florian Larysch <fl@n621.de>
---
 Config.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Config.in b/Config.in
index fcaa888b2a..1c488cad00 100644
--- a/Config.in
+++ b/Config.in
@@ -338,7 +338,7 @@ config BR2_LUAROCKS_MIRROR
 config BR2_GOPROXY
 	string "Go module proxy"
 	default "https://proxy.golang.org,direct"
-	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
+	depends on BR2_PACKAGE_HOST_GO_HOST_ARCH_SUPPORTS
 	help
 	  The Go module proxy URL used to download Go modules. By
 	  default, it uses the official Go module mirror, falling back
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
