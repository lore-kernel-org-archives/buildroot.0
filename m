Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378F6606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 23:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HCBTzTBl;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=W8BheEpb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7DFCF60AE7;
	Tue,  8 Dec 2026 23:12:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RTlPoKuDtfFZ; Tue,  8 Dec 2026 23:12:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3835060AC0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771556;
	b=mFc9GNQ5NPpWMmiiO8xJ0H+E8xs0IEnaupCC3WlTKbWJKGNDBsTTewx6Rvwv8HSqp3Pq
	 pvlWKD3esD54BuwtFLp09AXXDozmdxgT5jISs1RE7A/G0ySePHI8hGUBrbVTrBV9QEtIJ
	 MNvS0iP9tLj9mf9QlEOEvWUahrj9flSt9hgrvaqB+MCw2e7MVbHJd9H3L83E8zojfzJEl
	 /AUJf5QpRK5NRT2PZZGrexB7znY6/H1wEjNJGcGrfWYRpbD9Gw81YIqUChUjThpo+T3d0
	 VwOQS4IZyoyKMo+SM1BoTFH0Rn7RDS6gba0gDrJBZIRV7tMz5/T3KJohv4V08X7bsMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771556;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=uwlrufHD+bci9VVWWIbAp7+lZnTzHZx0tK5tmVyMI8c=;
	b=HxmnX+2C1zY/Azv4PyBpn+LWgn39/4yTr56Na0NwimQvOkhsmHBiQNpaI5I64fFaniAh
	 rnAHECaiuyRYAAkM9+YaBtYE7hGaXdOzXjnrRkALxBQve2dtldrg3AEb3wKmjJ7YXbu+k
	 gV0jtFDqX2gfxOgdNqLtToRfUlYDry0lTJTTOCnOES2mru74MOF7qxoLXpWia5Nft5MlG
	 FeFgGMLWhdid1rdd6IpgYsv0dLIoqKURLF7cAkdO/CDpgWgRmSLJqI6DWfy419oeljBE+
	 nNjn5KkkYwWB6gzrh+uNSDdCoOQUYo5VF4nV2f+ISNnKxLXnQLdBNQ0EjPBjEMoaXyw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796771556;
	bh=uwlrufHD+bci9VVWWIbAp7+lZnTzHZx0tK5tmVyMI8c=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=HCBTzTBl/N+vaD9C0hoUa2QsjGvJq3xyPBjygcY40F5o++jKaFnGwPcpusY82cZ1p
	 LxNrBGjZ5Ax2HF4f5k7ebkTfzI/MZIIa4D0dnczcKPMQnWqsVIV9t93EUftmqQSmKM
	 Jaabgg5lH90O7yj3dKjriEeGm7qu39SMLAJLVVFKrk6nxgsb+77rL/h3C/pPFc0ef3
	 ZikikoNtm5iKmf5y+PszEY/cyOzm2G5mkBmYT04DkGNSSeX0iqibUQua0iLgcy0jpM
	 M2Rv/8lBxQIucilyMm/dIMw4h93PPkoNoQ/EjXoB1oMzGpyODgQjkiwyE0eopurXM+
	 iBnTXcUGaw+2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3835060AC0;
	Tue,  8 Dec 2026 23:12:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BB84C1BF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 23:12:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AD2D2400E7
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 23:12:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BnKoimeb7_Tt for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 23:12:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5C6104005E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.116;
 helo=smtpdh17-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=W8BheEpb
Received: from smtpdh17-1.aruba.it (smtpdh17-1.aruba.it [62.149.155.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5C6104005E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 23:12:31 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id b4MFxT1HNkeHhb4MGxnM2z; Wed, 09 Dec 2026 00:12:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796771548; bh=TffhXGjOi0unXgpp4xG6yPd01D5APkqYvLk4WKambXg=;
 h=From:To:Subject:Date:MIME-Version;
 b=W8BheEpbyVrJrvG1ZKq9uSuTOQwx18fRhfypZhJ2q8yPEYAYamPcHyZLskVNvBQCB
 ebBiBEZfTRS7qlUASpwDauSAn4g5O+4pK7aUkQe4As6OLzPmiYE4CYcjNM0F7BjhFo
 RR8xaxH2KjNiT3e8CxwLM5NZxc7CkUefzRPSZdUJOSb7TsrvjfLFmStDZR6vixsooU
 pKe+a4ZhIZw107wD72E1qhOX1P2vdOpoNY74cZyXvlFUW2eFXbc9g62NLd7S5GD5dG
 zGVM77v/wCL8RLhG1j7la3tpZeoaq4nvkoOKaYBXxnbTbhnemSTqkUA4ufRppPeKQv
 OR1WA16kmMD9A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 00:12:27 +0100
Message-ID: <20261208231227.4141471-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHAosO5DVVSqAekq0bo+W+vXvafUDbzKJKRuauOnfk3novAshpRLRzualicJ1C2TR7z3nBdjxEScNOJEIBBChxJbeSHs+WzeEWOQBoeF3wP08gTOChQ8
 Ij7Vhg/maYfpW9n9Qb2iOXmW1iikNuzOKqobA5EPUh/zd1mVFdEvyP/Nqm8V+68TWSQ6sw2t1xUP6AyA3/Vm4XIrgSZYrp1ycsPCdwiNO5aK+OPG1R/Uaxt2
 wHp+ZR5F8ARugmT2BgE3kcQ/OAN4LgP2aNUAU36VR05w/Cg5HKmVLH/mCQDyaR84+anH00eSI9VoCsp2YoKtajc6b5Zqc96TdiWsiRuC87lV/rLN9FS9+5TK
 Z7qZ4M0n
Subject: [Buildroot] [PATCH] package/python-uvloop: bump to version 0.24.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 James Hilliard <james.hilliard1@gmail.com>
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

Release notes:
https://github.com/MagicStack/uvloop/releases/tag/v0.24.0

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/python-uvloop/python-uvloop.hash | 4 ++--
 package/python-uvloop/python-uvloop.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-uvloop/python-uvloop.hash b/package/python-uvloop/python-uvloop.hash
index 874d37133b..31b20550ed 100644
--- a/package/python-uvloop/python-uvloop.hash
+++ b/package/python-uvloop/python-uvloop.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/uvloop/json
-md5  1a247fd41018a438b73f89248e1c3316  uvloop-0.23.0.tar.gz
-sha256  28d160f51ab4da3b187063652e643dea6831072add4adc1e6d62afbe73b6be27  uvloop-0.23.0.tar.gz
+md5  44551e510fbbe02bdccf7866a17601af  uvloop-0.24.0.tar.gz
+sha256  5249873ab53a31c2593c5edcfe0cbb334c733b3f15740e0b8576bb3b66c7ce3b  uvloop-0.24.0.tar.gz
 # Locally computed sha256 checksums
 sha256  377025287798f9dcd819e1f826fa5fc5e2f382528691ab0528c5cf8c8c282c27  LICENSE-APACHE
 sha256  6dd4c399f26de043d77a2ad7e31db4cb5bf08ea8368b0a42d6e158635cc8ab62  LICENSE-MIT
diff --git a/package/python-uvloop/python-uvloop.mk b/package/python-uvloop/python-uvloop.mk
index 6f5767d165..763fda64dd 100644
--- a/package/python-uvloop/python-uvloop.mk
+++ b/package/python-uvloop/python-uvloop.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_UVLOOP_VERSION = 0.23.0
+PYTHON_UVLOOP_VERSION = 0.24.0
 PYTHON_UVLOOP_SOURCE = uvloop-$(PYTHON_UVLOOP_VERSION).tar.gz
-PYTHON_UVLOOP_SITE = https://files.pythonhosted.org/packages/fa/42/02c739ce85fb2ee8d99212c61417da8140c6b87e9d97c430bea520d76044
+PYTHON_UVLOOP_SITE = https://files.pythonhosted.org/packages/4f/07/10cae3b876535a0b9d7fedbafb15a25b3c076aad6908cf06810c9447c453
 PYTHON_UVLOOP_SETUP_TYPE = setuptools
 PYTHON_UVLOOP_LICENSE = Apache-2.0, MIT
 PYTHON_UVLOOP_LICENSE_FILES = LICENSE-APACHE LICENSE-MIT
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
