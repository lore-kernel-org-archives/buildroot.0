Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0F7606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XWnqM3Sq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hdXq71ni
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1FBD081F87;
	Thu, 10 Dec 2026 14:09:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y6ZU2cbZJg_B; Thu, 10 Dec 2026 14:09:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7886E81F45
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911751;
	b=Uxsg90aJP56dGgZG8oni4A4qXe1RLBFpqyIjUKtvmZB0Z6OvvfeKmxpl1YcWc4GNbtdl
	 Jo6UhunIY6jEjEip5zeWEN6f2KDmBkqmsN9K3AcfZc1t7tAncMTxCvuHqvDX++if6Yych
	 2QxZ0dbr6Q2FoTD+18BTov3eKPthUGuJrQedrCFiDdXnEh4cVrAu0jSEa8qtPTSWMQJYN
	 PzuCIl5QX3We4D7laOsA/OK45j5EoyI27nz3Rwt0DAILqEfvI0eGr+qNgr9vXyusvnU2m
	 jP1O/oYCR91kf6zTGlhJwpZGjeR0VmALaToJj0cPBmQLiPALSNNV6xH/QLzDnx9d7mA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911751;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=QegBMmZr9h7nPDisXjPTPyD5L/wyqti9/dcAhVROzN0=;
	b=HBoYdhLNqCl1od6hLPHAT3MWG3uWgAF4YPEcDz3a/PMWRSyFjEE94VTGJ664qkwpGh9W
	 RdMoaU4grtjsksOC/vwQkilhbY7T2vuE0RZg84EG5/LK/NfFKKpat7AvFPtPy0Tc+wkwA
	 vN2Gh3a3uHGwjZh7UASDI1AkrW1uUQwQ0MbO8oG73EvajaukP4IfIebnYjOTvdaojpJvj
	 POG53g5B5p8zkLeS0r2iqYKekfZJMptHnFpFG+cWwKwMplH1ksb8zbmQQssYiDQfB/lIZ
	 GME0wBJc7GNC1AeJVRDJF7r+xWxSThslbxMdEherbMnK0bQ80+ZPIJkIllHwfPEbQzA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796911751;
	bh=QegBMmZr9h7nPDisXjPTPyD5L/wyqti9/dcAhVROzN0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=XWnqM3SqIy2sH9DpztXsVK72uB5XkSqJfXzzbsrO3glejEFBNMk0HAgtGFBnuL6EE
	 /AlFPhl2qCvuIzW61UyHsiPfEP/03o5xO+q8CakO321MTo1ruYxLTQwSPSDk2EU1xr
	 kkm65WDHiCdXBROjXwm1ZuSa/xB8oGwu+BpY7cegnI97ofjVlXkVBJ/s0duh7i7PZt
	 1NUpaT9xAzZLW9Bf0AZ6xJQv0mbND0A9HpufJmugBQpM8fdbKua9mEGB74ABChiwVx
	 T7eAq5Lh+n1fOa9E5EVXjABZilAy8fImmtn5kC3gf7yuwXakFZdubdGm0dD4jiLYz0
	 qAhZMBi+2b+dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7886E81F45;
	Thu, 10 Dec 2026 14:09:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E6ECB2FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D904D60A72
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xPwNDWXX0g5a for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:09:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A7296608BB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=hdXq71ni
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A7296608BB
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:07 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bepXxcoov6VShbepXxX6tS; Thu, 10 Dec 2026 15:09:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796911747; bh=+b603427Bd/VlVT0vGOFperowiGnuULFgWgU3DLO6Rs=;
 h=From:To:Subject:Date:MIME-Version;
 b=hdXq71niiXdiIPqX4Q7Q6oUxCD62DPN7Fvy9Uz6oGoTXkwvdMFyBxvaONcgZEQJLE
 ELTOoI2c29pXC6vcDy+4xDezicAf94PyFAtCoqY7nzspfQj/xkrMzh17H8yM+hXClX
 uAxxKV9RzMs1H0JwUvVBTBNPCFwH6DOsupNX8frrUfyWY2t8GiVJfNwCtOWIci1UEx
 RcJI3aSCyDLsn2kMvUvBHnd3+6Pm2eKCuh/jMWKJN/hcAy/yCmDEMW7pqHL35GoBG1
 auV392Q2OIAjwaiKdgeo+Eo4UAChrmQO6UvEf4SMvB8cKBh2Jn0Dd/zPxrRfhSJVVb
 wQwZDIsE8oGWw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: christian@aperture.us,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 15:09:06 +0100
Message-ID: <20261210140907.1422283-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJCcjyb7/4zv6Zi4ZobV40WVHKwEOXHBf5OMzVhvEL3sF96JUfjL6hXfpevevjBcyhKvsk6FxsNt8ykUUXhHSo6rPWap68JZ9nv3mI3dv/asOTi3rdfG
 sA8rVcvN4rBez6a2g2oBGz3/kDZLi8qXie3gFjVKE40vuFfI0RozNi+EAYU6FCuUhxKY09Kk0dRN3WZRR/9ghrrdPcH4QyRLH+cI7AFYFzhknBIg2SWd7kzs
 q2o9anktfkN3cbDpO2EkFHBc3knbvVA1adWGOliwuSEHBwIsaq/y2Il3cdUkuxOC2iaWaNsDJRMSNyg9E8OAfA==
Subject: [Buildroot] [PATCH v2 1/2] package/batman-adv: bump to version
 2026.4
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

The 2025.4 compat layer selects the code path from the kernel
major/minor version only, so it breaks with stable kernels that got
backports:

- 6.12.114+ renamed net_device::netns_local to netns_immutable:
  error: 'struct net_device' has no member named 'netns_local'
- 6.1.159+ and 6.6.118+ got <linux/array_size.h>, so the compat
  header no longer includes <linux/kernel.h>:
  error: implicit declaration of function 'ARRAY_SIZE'

2026.4 handles both cases in compat-include/linux/netdevice.h and
compat-include/linux/array_size.h, and supports Linux 5.18 to 7.4.

The GPL-2.0 license file hash changed because the file now lists the
GPL-2.0-only/-or-later SPDX identifiers and the FSF URL instead of its
postal address.

Changelog:
https://git.open-mesh.org/batman-adv.git/tree/CHANGELOG.rst?h=v2026.4

Fixes:
https://autobuild.buildroot.org/results/a0f/a0f790196c6796fb7fd281b905bad840f801bcc4
https://autobuild.buildroot.org/results/3b1/3b12ab8b340ea7f699b0d68fd485551e69a0da1f

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* no changes, resent as part of the series
---
 package/batman-adv/batman-adv.hash | 8 ++++----
 package/batman-adv/batman-adv.mk   | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/package/batman-adv/batman-adv.hash b/package/batman-adv/batman-adv.hash
index 947b75cb30..3690557629 100644
--- a/package/batman-adv/batman-adv.hash
+++ b/package/batman-adv/batman-adv.hash
@@ -1,8 +1,8 @@
-# From https://downloads.open-mesh.org/batman/stable/sources/batman-adv/batman-adv-2025.4.tar.gz.sha1
-sha1  ec1e431bda8bd6988e25a54ab18b5ff127fabded  batman-adv-2025.4.tar.gz
+# From https://downloads.open-mesh.org/batman/stable/sources/batman-adv/batman-adv-2026.4.tar.gz.sha1
+sha1  747dbecf976215602a716c878a8d5cbc1d4b7131  batman-adv-2026.4.tar.gz
 # locally computed
-sha256  62490a8f8b58c02e819216f3e963249984645d3e460156a043b73fc53e24f86d  batman-adv-2025.4.tar.gz
+sha256  022848e450e3ace29e7510eefc0f876e4f7c780bd52736ef2c80359e9e333a20  batman-adv-2026.4.tar.gz
 
 # Hash for license files
-sha256  cecbf53d1148e13256ac29f8b900655b7fc8dc12d59939a95bc2323ea1747025  LICENSES/preferred/GPL-2.0
+sha256  8780e78a1a737e127f25a65f6d95269bffd36158dc261114de7859b490bfc5aa  LICENSES/preferred/GPL-2.0
 sha256  323c587d0ccf10e376f8bf9a7f31fb4ca6078105194b42e0b1e0ee2bc9bde71f  LICENSES/preferred/MIT
diff --git a/package/batman-adv/batman-adv.mk b/package/batman-adv/batman-adv.mk
index 2ed090031d..e34a904a23 100644
--- a/package/batman-adv/batman-adv.mk
+++ b/package/batman-adv/batman-adv.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-BATMAN_ADV_VERSION = 2025.4
+BATMAN_ADV_VERSION = 2026.4
 BATMAN_ADV_SITE = https://downloads.open-mesh.org/batman/stable/sources/batman-adv
 BATMAN_ADV_LICENSE = GPL-2.0, MIT (batman_adv.h)
 BATMAN_ADV_LICENSE_FILES = LICENSES/preferred/GPL-2.0 LICENSES/preferred/MIT
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
