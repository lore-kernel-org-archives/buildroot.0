Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDFD606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PNXdLM/d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A4LqHq1r
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A897560AAC;
	Thu, 24 Dec 2026 18:01:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pwdhkn_XRrZN; Thu, 24 Dec 2026 18:01:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8672A60AA5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135313;
	b=tS8v3mtlGmEDcvwRW+GVy8jnJwxI2Vej6iBPVndf9t6jMLAEjzhuvNnhPlyXTJMWGDdR
	 N4vZtVB7AGXx1Dr3rh/Z/s6yzJjpZiPb7wu4mp9guO/+zSTvgTtyc03oDqrdFXmuFZMS8
	 pciiR4+JFoQbXrF+rX1vciHXtFP8bEKHZe8LPC74uWxg5u/d+cGZCuKEcDpYcwDK7RhZK
	 3NBUORO9Roukn8zriFGhvUVgWnoZv90Z4QZGRgG9ppw55eHNlCVuSBoUqy6vVlz/guwA/
	 2+LgBU98ScpIx4J7kdfVW2VRQYrTWCTL9/4EL0okE6TrOE6Q3VuRDmcYRHJtkETeCpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135313;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8DW+oD33sVc8szM+U5sIoBHbS++oD61i2/tTDEmlVXw=;
	b=JXQVWOIX0pdgvItNV9CbCwXcPKtxdL60b2m1Q0vAkNx3TDkc0ZaNlKtL/MOFuQrKGx6a
	 pMNj4ViXVxXqaHxDzlFSZkUhLzVZA2UsdRHchseaXSo8CqGpVA+FUaUAElTNdShVQL5Ci
	 RVtey+jv6HZJUDrU+FI0HJ0EVNlrnDvbjQNvcL8R7awG4VPPO2/FZfSrOk6FtLvV9txxW
	 xBzNx7Pa10HD1JYq80BdQ8IxRORhx4pGORzO1+IloojoxtlXpB5dc1FUHFOx9wNR89yjy
	 k5xNlFYBzoyIgXTQY1LJOEoKGtLtSw2BrvZUrG+XsClZymOOpNUedqU4/5J4JHqbkdQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135313;
	bh=8DW+oD33sVc8szM+U5sIoBHbS++oD61i2/tTDEmlVXw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PNXdLM/d+pprEkRiUGMlFvmo8eAtJwTFZr8bX+QHKO5cUWHBXoYJLSeo1uJQVvCxC
	 Yy8ME5bBNwwWuC8WykdAQ055JNRtsSqBEjXF0LBIGgwbcPV7i4C5oEondpcyQUD3WT
	 MJ27X4EpY18xyaSTKqYRopH8N1v6/UfYoPS1grRC4+rf13rrbAdHuVrS0PgnOD6ftC
	 8NbONnRP3PYigU6ctyAkBq5ckiAfZap565pMIc5w+tPJinQdgF/+N4oIUoD/bBZAvh
	 3zgBEGZYeiPNRf1GFMa/oFID+yl0kvakz9/B3saGTUWaCchr6AEXB5MJxAREVg/aLp
	 DslqHcs34O4Eg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8672A60AA5;
	Thu, 24 Dec 2026 18:01:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CE38575
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C058B80B33
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ehmvQ8_FO8l for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AFEFE80A96
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=A4LqHq1r
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AFEFE80A96
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:44 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn8IxRf1JFTWRgn8IxBSVw; Thu, 24 Dec 2026 19:01:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135302; bh=fmnECSN6Mb43+VrgWcPPPNhNms02zxnaqXq8R/lI0zs=;
 h=From:To:Subject:Date:MIME-Version;
 b=A4LqHq1r32tvY3k2Ql6rGsdNKFItcX63saFPLeq8Sj7lm24yAeSgkeOo0j0e+ZJPa
 pdgv2DesWwfrW+FhM4wucoR6empIdvypcq4qIab6FghKrzuqgVNDWT5QFvblmXuKAu
 DOKMwlSRsXearnWuZo4aQhymdKk8fVqlI8g4YdF6jnedJKZSqQF6k25pTOJz5Y9bSI
 tDbyKk82/oDVP8QcXueQfuABsHAJpy2+eOGdYypA3Nz8sVk4LmKmFApGwIas/5ctQI
 PkOqRaLQ8nam6K6mEXU4jYTQ3p4zZOS+TXOErfEO9yS5Hidm0Sf60WROtKr1yN0q7a
 1ZxN9FVptqHAw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 19:00:53 +0100
Message-ID: <e1ad2d8ce3531a3de8a7ed3ea7131a97f140e51e.1798135259.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMLNxidW9fmA59ngGgm69asMlLM71XFNSNLQNfWf6iCd0QvKM5t1uvZJcKbHcd5n3RWi+Wstu5XaH8NlPZjLy8PwSgexV6B0epUMDT0tE7Qmu6FwhMGl
 VlIvn1FIAj1unaHhaAKpWQUnmxv8pFAO/nLmmJlhdiOCJkp9ZOk4TNXMnwhrmyFc4XSUpBnOLerKkaaVj4aItfW9tJSiDvjcR8bMhJtQqHoHVfR0mUzp2HPo
 IBqxPJE879ViVpOcokqH0Q==
Subject: [Buildroot] [PATCH 05/11] package/riemann-c-client: fetch the
 release tag via git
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The archive generated by the upstream forge changed compression,
invalidating the hash even though the uncompressed tar is identical. Use
Buildroot's git backend to generate a reproducible archive from the same
tag.

Fixes:
https://autobuild.buildroot.org/results/b58b3e30d3d9fa832df252d7d0b321f04dde1711

Fixes: 1d10e677b8fe ("package/riemann-c-client: bump version to 2.2.2")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/riemann-c-client/riemann-c-client.hash | 2 +-
 package/riemann-c-client/riemann-c-client.mk   | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/package/riemann-c-client/riemann-c-client.hash b/package/riemann-c-client/riemann-c-client.hash
index 9daefc9c19..cdf2898043 100644
--- a/package/riemann-c-client/riemann-c-client.hash
+++ b/package/riemann-c-client/riemann-c-client.hash
@@ -1,4 +1,4 @@
 # Locally calculated
-sha256  468c2d6cb4095e581927005a1dab13656f5a9355e4c68a3a25fceb5c6798a72f  riemann-c-client-2.2.2.tar.gz
+sha256  9f7f1bd3f6578078e0b46d81f7ef41daca7071b36bd6c3bd6f7857e4bec61d2f  riemann-c-client-riemann-c-client-2.2.2-git4.tar.gz
 sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  LICENSES/Apache-2.0.txt
 sha256  6fc9e709ccbfe0d77fbffa2427a983282be2eb88e47b1cdb49f21a83b4d1e665  LICENSES/EUPL-1.2.txt
diff --git a/package/riemann-c-client/riemann-c-client.mk b/package/riemann-c-client/riemann-c-client.mk
index 952962fbe6..fa4865a46e 100644
--- a/package/riemann-c-client/riemann-c-client.mk
+++ b/package/riemann-c-client/riemann-c-client.mk
@@ -4,8 +4,9 @@
 #
 ################################################################################
 
-RIEMANN_C_CLIENT_VERSION = 2.2.2
-RIEMANN_C_CLIENT_SITE = https://git.madhouse-project.org/algernon/riemann-c-client/archive
+RIEMANN_C_CLIENT_VERSION = riemann-c-client-2.2.2
+RIEMANN_C_CLIENT_SITE = https://git.madhouse-project.org/algernon/riemann-c-client.git
+RIEMANN_C_CLIENT_SITE_METHOD = git
 RIEMANN_C_CLIENT_LICENSE = \
 	Apache-2.0 (lib/riemann/proto/), \
 	EUPL-1.2
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
