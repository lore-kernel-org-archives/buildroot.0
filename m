Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0A7606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 15:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SV36zJ1p;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=trabucayre.com header.i=@trabucayre.com header.a=rsa-sha256 header.s=mail header.b=FtCBt6bJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2FFE4605E3;
	Sun, 27 Dec 2026 15:42:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M2MsRjtGtTB5; Sun, 27 Dec 2026 15:42:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 53D7A605DB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798386173;
	b=ABXLmprZbDtIti3tm3OXKRaxfZlbHPyJvPVMa+AuntlbHUaO6CzxyHr8A2Js4vSQ3wMG
	 HUDwKL2Q02Vvs7PpjMOk6cySOloogMFhE17PB6phxKD/5V+QYDVzbJqYtyUJWxAJOgZnp
	 VUJwWM4w/ludZAk712pWXfr/A8teyFbemdW44dOhUvHrzvTUNIkZz/oSdUOhLztxMcCRB
	 /gL0uxSxZ6tqW/pSxlIRtEo4hVvhnzYE+S7aNRA2XbkcCqKLuaO3ZBJ9FItIrgAkw2qnH
	 MlhFSJ5hrKFbTkjPtAeR4zGvreiJYOZDt1fvJHaL9xtQXTTHpUcQIFNKNceCu/w1gbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798386173;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+WvUFXBX+BvKXrWET68bL99mDpx+IB/gb7vPj1Fo9k4=;
	b=GOm4tpEISfW75+Ze4hHbHBLr7N01fSTiQH8kiRUlHfPK+kxadA1Li+E4t97OVXxJ/ZSm
	 H5AmQTlfOsNwslHHpsgbl70EuIUUR/BNgqTY6EHDzAjW5ZV2DzGSQVujYlLTLwhfbaUaS
	 0ya0vQCcxhKMFcKabEYxlB0udWIzUb4IHUqBbfe9ynFdDLdYEA9q9HyAe1xgnMZDLz/RK
	 X6DVN1vSs19ogsz9g38IYnpFEOMBDADB0DA80oiKQWUu2mAOv9PiIyrw7h31WtBePbZ4r
	 9UwW7bjkvMf7CaZI0peVIbuPQKNkjBURu6NU3Rw30Sgfr4jS3GU5atjYjWeUcVfr8sA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=trabucayre.com;
	dkim=pass header.d=trabucayre.com header.i=@trabucayre.com header.a=rsa-sha256 header.s=mail header.b=FtCBt6bJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798386173;
	bh=+WvUFXBX+BvKXrWET68bL99mDpx+IB/gb7vPj1Fo9k4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SV36zJ1p1Qul0LUGkcKLYqB3ibBoz/xQ8jW8UvYpybrv7wIp89EL94AC1Pj6pvce0
	 O/gV0yXA60YRBBLKdZRpL8Ljnfj2DWZRGyVxiHfZprWadfow4mvxEisnQxB5wRNuII
	 UX5C2vy4544QZ677X1HnnHzNn8G/dttoZPgxvsCiMKNtUrzkdaeZdcZJymuryfht4q
	 aHmmkR2LjZBwfDUYrcTyug068arAqWUOKJNP6EI/tNSihtsShZ9wIShWu73s7tDgiu
	 KwFpPTBqvbD/qFYe1uMNd9apA2KneaiHuDdf1w1JnD7RrxdFr6RdSTf9inJRoPuhVD
	 1ChzIuVpJVfmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 53D7A605DB;
	Sun, 27 Dec 2026 15:42:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DC0B7D1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 15:42:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CCA2E605DB
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 15:42:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sy8i1Kxoq2kG for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 15:42:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E0760605D3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=54.37.254.54
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=54.37.254.54;
 helo=kmf2.trabucayre.com; envelope-from=gwenj@trabucayre.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=trabucayre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=trabucayre.com header.i=@trabucayre.com
 header.a=rsa-sha256 header.s=mail header.b=FtCBt6bJ
Received: from kmf2.trabucayre.com (kmf2.trabucayre.com [54.37.254.54])
 by smtp3.osuosl.org (Postfix) with ESMTP id E0760605D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 15:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=trabucayre.com;
 s=mail; t=1798386169;
 bh=tymb/Ff8k9kTiFXLyMnZStHhKF4C14TeUou5yAsVucI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=FtCBt6bJbg3CVJCBVRqUe7Qekm6Q5IdOlCrWSdroB4IvsQZgOIwka1Wi5U7LTKBmG
 lFAgim+WCtX8GbBkAyWcmfO+VcU2ucTkbb0i8SEiJt/ipd+keE7bKPwDrqssjzE3gT
 Hgmiz4QrHJ/UPYOJlENhAxNoGIM3o8ANhYoL/tYz4cfhtsYndVCusW8QaITJ7xKidu
 a4cc9nuQrBfXAPoCSnqKxBO9pPmAa5c1UveOpLuWOT2jO9yIlcKGdrT1nJyu++MY3D
 3clHWcoSqfQEh0dAdQFpHXQxCF4iOZ7grkPC11Vj8YH+trWRMKMY31vJG2vlALhz/p
 +wr5inZoLTtcg==
Received: from kmf3.. (localhost [127.0.0.1])
 by kmf2.trabucayre.com (Postfix) with ESMTP id 260C8160005;
 Sun, 27 Dec 2026 15:42:49 +0000 (UTC)
From: Gwenhael Goavec-Merou <gwenj@trabucayre.com>
To: buildroot@buildroot.org
Cc: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
Date: Sun, 27 Dec 2026 15:42:43 +0000
Message-Id: <20261227154243.200670-2-gwenj@trabucayre.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227154243.200670-1-gwenj@trabucayre.com>
References: <20261227154243.200670-1-gwenj@trabucayre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/2] package/gr-osmosdr: fix build with
 python-pybind >= 2.13.0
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

From: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>

gr-osmosdr uses GNU Radio's CMake helpers to detect Python and pybind11
when building its Python bindings.

Since pybind11 2.13.0, CMAKE_CROSSCOMPILING is ignored when
PYBIND11_USE_CROSSCOMPILING is disabled/not enabled.
Without this variable the build fails when target and host have
different architecture size with:
[...]
Python config failure: Python is 64-bit, chosen compiler is 32-bit
[...]

By enabling PYBIND11_USE_CROSSCOMPILING for gr-osmosdr since the
option set when building GNURadio is not propagated to packages
using its installed CMake helpers.

Signed-off-by: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
---
 package/gr-osmosdr/gr-osmosdr.mk | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/package/gr-osmosdr/gr-osmosdr.mk b/package/gr-osmosdr/gr-osmosdr.mk
index 6194021e06..46fec4807c 100644
--- a/package/gr-osmosdr/gr-osmosdr.mk
+++ b/package/gr-osmosdr/gr-osmosdr.mk
@@ -25,7 +25,8 @@ GR_OSMOSDR_INSTALL_STAGING = YES
 ifeq ($(BR2_PACKAGE_GNURADIO_PYTHON),y)
 GR_OSMOSDR_CONF_OPTS += \
 	-DENABLE_PYTHON=ON \
-	-DPYTHON_INCLUDE_DIRS=$(STAGING_DIR)/usr/include/python$(PYTHON3_VERSION_MAJOR)
+	-DPYTHON_INCLUDE_DIRS=$(STAGING_DIR)/usr/include/python$(PYTHON3_VERSION_MAJOR) \
+	-DPYBIND11_USE_CROSSCOMPILING=ON
 GR_OSMOSDR_DEPENDENCIES += python3 host-python-six
 else
 GR_OSMOSDR_CONF_OPTS += -DENABLE_PYTHON=OFF
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
