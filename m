Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D404606A32E
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 20:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eIXkLLao;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UK8FJsa4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03CA982369;
	Fri, 18 Dec 2026 20:48:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cbo9tt5NmaEH; Fri, 18 Dec 2026 20:48:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4049182538
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797626916;
	b=QOQVDwMttqFeWl9mVTR7xakNpNI84kT2g4SXv32wQpKDme9rIllVdkmFGR7cUyWmrIGW
	 Ef/ETXkvBb8A0iQVKJK4H5AEKAH7/1yn8t4vtKKVlBTQrObvO3Z9itjbPF8gir9B3RvMI
	 3lXVpK7d/l5cnYQHEDRo+eghI1ZTyF/jYODGc/hDtniukH4+rwf5TIfYdKRFno84y2zH6
	 xEJWoUviWKENR7Ddl+BKNwJinYv1k0viX9GW0WIH1ZXWKSgvoTZ3NqL59pQ3kM11L7KH7
	 LAnI+JRiIi+E5q85QSgHv6cTU54y8LX8htSELh6mhnxHjkkMP+7vwOSiRUAL4Fz7dJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797626916;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=7nLD6gm+M0kcCKAYr9G/tIJAieXqYhlkuYOAGSaYEY8=;
	b=NI1CvU5zBQ1oFo+mUzZE9/irGjBB626XzAsw0TT9Plb6YrojpwhyHqRv+Ckh6AsJmsO5
	 I7GPzGiSpu5Z+y1S4iYCBGCi7O9iqR95y0wxnMV46+9qnakr9BxWFwp7vpaAXAQod/leV
	 a1mOvEnD5lJMTfBqkGONXgT4peBJaJE1e9ZS4eGrBV2pN/URJ0B+EyVQsM2wzbb92OOvE
	 59+EX9if6vFeq3jx+pdcWry6bOw5KSexGZkQiEa2CTA53Iwl04vZNWwLKSMbT51Om5j9w
	 v9oNBXjl6kAfGrw9+zwgtRpaIeQgEanOD4kQPmcGKBDk1raP3pDEh+xCakwU40joDUw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797626916;
	bh=7nLD6gm+M0kcCKAYr9G/tIJAieXqYhlkuYOAGSaYEY8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eIXkLLao9l8u+QZuFJ3ZJ6Y6gnxsZ119Ut+/FaZ81z7M9PcdhYmR6WkWvIugK5sW7
	 4lLRu7vAVJQ2kxI+2nwJxyCC/MKiz7KaGoHbQLqGiiJffZR9t/nJNRBDlHHgzc53p+
	 HxQ83pZ9vHJbhkmgMxX0fUKkVtVhAnliTw0RCNh1G4RwNee/VeOGgCe0iyo2UGQ4Im
	 MaAEx8sOgw3CjrooW63SDOcOsEWIxKmmFLATFEgb80aFalonchBFm+zX62Qy5L12Gn
	 LyOGklEYPBpZTGW/PHYx6UC5ufMb8EiT71Ifdi9qTFfIn96rHARDA3x9tBpR+q8JAL
	 KycV/GCV353Mg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4049182538;
	Fri, 18 Dec 2026 20:48:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CEEBBD62
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:48:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B534640286
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:48:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y387UAgqZ93D for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 20:48:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 58CC54008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.177
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.177;
 helo=smtpcmd15177.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=UK8FJsa4
Received: from smtpcmd15177.aruba.it (smtpcmd15177.aruba.it [62.149.156.177])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 58CC54008F
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:48:27 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id eesKxje3r75O9eesLxeKNo; Fri, 18 Dec 2026 21:48:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797626905; bh=p85n3kd1mGUHNitEKz5zCZd30i5H4WD4f/X/GnsJhz0=;
 h=From:To:Subject:Date:MIME-Version;
 b=UK8FJsa4+mTPPpRJ2k7i0iqkH5vfVtd0BnUEWOgRtfN1Vrv/IditVOZx2cz3oCjgi
 cYbaIoo4kNV1bpv0Ii7ILmXljft2rPhkMv7qjB8VD53broAjb8gEBMsXUOYTKBnbBu
 t0qQ5x4RHj7Sr2CvUj7+sT839BSPEf8GtEu3NlNyIC3QqxQNAmc9n0V+2Cq4d5tS7i
 BWO/Y0IDBiTiA/7JLMYmoIwQMkYl12enQu/qEv4mybDYKWqUBsYzfBStj/Eu00sKZu
 Nw9/OYW1aqCzobO0oHLyzW73D89Yo7nab8GBO0ToKxR7fxS8l5KdmPDWrP+8+OXhzN
 EbO9ZZzsgtvmA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Fri, 18 Dec 2026 21:48:21 +0100
Message-ID: <20261218204824.1256579-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218204824.1256579-1-giulio.benetti@benettiengineering.com>
References: <20261218204824.1256579-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAoyES5p1i98t84DdkODRQWVRABlxRgRoGXilc72MU0p8DDTUbVImFAwwXkjaXZW3QBl4IDUqPVwn1jv/UrcR3KQRaIiU9F65jtGJvoq1yAJt0e1fa8f
 oDN3sfSouMLYc+E69TdI2dH78vtsLBpGPeZJIRry8MUebm46xa9HmNaEVeovhcCUop9vo2QzzMzz62bg/YauVVPKGYz+uT1VYpYuIHMURn2cEc6QvWrNZeqD
 MIihHOCnTKpFQY5TJUkUXv2ggrTBWRwX7I6GCP22Ra0=
Subject: [Buildroot] [PATCH 1/4] package/libnvme: bump to version 1.17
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

Bug fix release: memory handling fixes in the tree, MI/MCTP and
fabrics code, sysfs UUID/NGUID/EUI-64 parsing fixes and stricter
validation of device responses.

Release notes:
https://github.com/linux-nvme/libnvme/releases/tag/v1.17

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libnvme/libnvme.hash | 2 +-
 package/libnvme/libnvme.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/libnvme/libnvme.hash b/package/libnvme/libnvme.hash
index aa316fbf72..d01e094cf7 100644
--- a/package/libnvme/libnvme.hash
+++ b/package/libnvme/libnvme.hash
@@ -1,3 +1,3 @@
 # Locally calculated sha256 checksums
-sha256  1d850d5a871559abf641d6e6b63bb86047e4cb26f3ad144597c2c64b3cff7231  libnvme-1.16.2.tar.gz
+sha256  a73e9d3d14bbd7d9d5c79c6d470bf136e94c76d89ce2dfbc384945ad9467d8d0  libnvme-1.17.tar.gz
 sha256  dc626520dcd53a22f727af3ee42c770e56c97a64fe3adb063799d8ab032fe551  COPYING
diff --git a/package/libnvme/libnvme.mk b/package/libnvme/libnvme.mk
index 55108cfc49..619f169ef6 100644
--- a/package/libnvme/libnvme.mk
+++ b/package/libnvme/libnvme.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBNVME_VERSION = 1.16.2
+LIBNVME_VERSION = 1.17
 LIBNVME_SITE = $(call github,linux-nvme,libnvme,v$(LIBNVME_VERSION))
 LIBNVME_LICENSE = LGPL-2.1
 LIBNVME_LICENSE_FILES = COPYING
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
