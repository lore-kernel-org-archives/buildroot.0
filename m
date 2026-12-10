Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BE8606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 21:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U/3M+izT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A900E811F0;
	Thu, 10 Dec 2026 21:43:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LKKMi9on2Z3M; Thu, 10 Dec 2026 21:43:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CEFF881127
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796938995;
	b=bnJfDZv73bqNpD8hn/fX33EVL/ClcpSo8J84GK4MaKTNhXajFmnDP8JweKtDc1qdrVIc
	 8Ufiydmtc8Kaj8Bv3pTFAfAhikN8bfBVqtyEqFUe9ivDWcsgRiBVPeV1p0l+Kwu4t/tPD
	 cjxXyi+FkOARc8wpyGU1dlCryOCc0yyfhQvinlzSwVdMQQlXRe+uIuLYQEIMj+NI7xjvs
	 iCN08FH1bN+kZMZcAwViVsHkVmFD8k6D5pzlydoXPn4QuAGQfHuoCylIqSHxbqg4ywPk6
	 MLwYVQrHG3CyyrT4dBW7wRowV156480UzzKvsvqjMcxqoswggmlPB/593d7haiL3Zaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796938995;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=7OBCBFTi7mFaucPJLRHvi1u0WLUl4gae94aohJ41SkI=;
	b=SsVcCLnDgLOT5LiKZsKD9hqsmVZWJE4wX89bvdBzVTjUtt8PNxqY83EOi0XzBP7ogbdW
	 B7iYygMa97AXP/x8iE86E8E/3CE4uaokz3vl4XeGyMSoUneop/42KYbYg6ChlDHwCYYnJ
	 2Ahq7mV+bVtgalkr+qPfNUpGSzA2WCMqnJt1tgRZ7tzGdNm61qXRw7jUweJySjx+cArvd
	 vXAjyDTtnEuVwYQfQiEHYgLLN23po3zaP0MzqocbAWH/+ZscmJducFqRSf3WtB0u95VQY
	 izFYwsPZOYhkiI8cbZrIoG0KEoBb6Lf6t1/ILCQOom4HLIBiRIAx9E3iZ10w/DB/zQA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796938995;
	bh=7OBCBFTi7mFaucPJLRHvi1u0WLUl4gae94aohJ41SkI=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=U/3M+izT9+B49Bli5FPwlQPdksbxY6QZwvf97bK23BZrRqkxpc5syXWtU7Gsygkz5
	 TxhMS9K6zo9m6urVtLonsCgks3BJHxA3Ooi8RwuUcQ60ZLVs/WQZWHPQZdtpW3NMhq
	 eKb/j0lB5yj/tFW4N2TqIaZPr4wNnt+f1ju+4bq/zBTT04OHdUcHjhMgKB+rk0o8kD
	 dH2XUCT2oINKsqjsnUGtrhZo45534kxo42aWEiwaYSNKVsArgqDMRJcSR2xkV01+ej
	 a9m19W/216fY1WFwBe2geCXJ9/KG7RS3UOlvMReV50aCnM9BIapBFLK4rLSCTcydh4
	 QM+zGfBJbYyHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CEFF881127;
	Thu, 10 Dec 2026 21:43:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 93A112FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 77FAA60B6F
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LbXFC6QoOF4i for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 21:43:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C55AC605E6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C55AC605E6
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:05 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796938983; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:Inul1jFaVEC5ttda2CwIYvHp5Ld4
 SvAy5HhUClCRuA3XP2iI42/m7pk6m7Js+ejdZUtnXbRigJGfKSA5rzD+i6/h/+p0cLTbL5DQUJg
 gI4ZY6U9C1g50/3+0Rw/9pFNok4u3EKWgSM57n+1FJ09S8ZKcD4kUoe/sT4sZtIufDuJrQ2Tq+E
 8ye1D7ka4tEWf5nYxQnjyS3aqqIJZfvioT8eRZXnucogVO+L2FKsTd3yUHAOo8wJY40gFlREtRX
 6o0Dex4k4ej47/RDRfY1YXcdNzy3Zty871W8293MLRVbc2nU+Z48WgufPlPPOurt3xCQ11DU1+2
 PoUCKy35IjlW8w==;
Message-Instance: m=1; h=sha256: gvhS+1Up+dr7RJpTDfmaBjiR7ElhCb2mPs8maRZJm6A=:
 YH5qX8pJFrEJUHqr+0NEU0XXVDIws52GRkjS7Em7UFM=, sha512:
 iLogahANCbzLft5Z1gB3mVPy2zzuda+clj/msiPMInnX7OI/DbfHxm7YSUFv1OkR+GhHOB3Lk6kB8EgMWCCSZA==:
 +Wbj62I3kl1tvbkOyMq8D1mJnCYQ78lI8aFXSl3GWgQTo9KFcnlign7JTICanHtvGHS2QEzSo4lgOZ4tPGsl3g==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MYvcA-1xxr8N3WjY-00Pead; Thu, 10
 Dec 2026 22:42:59 +0100
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Marek Belisko <marek.belisko@open-nandra.com>,
 Simon Dawson <spdawson@gmail.com>,
 "Yann E . MORIN" <yann.morin@orange.com>,
 Peter Seiderer <ps.report@gmx.net>
Date: Thu, 10 Dec 2026 22:42:47 +0100
Message-ID: <20261210214249.2200055-5-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210214249.2200055-1-ps.report@gmx.net>
References: <20261210214249.2200055-1-ps.report@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:yek43Lyk7wDN+ndiTtH9cum+7JZJXKNVK2A/Xn4qi+/dSdX5Ed4
 U80ZSLCE4l8IBrK9Kio5QKOeMbrnu9hii6YFrZ+WZxiYZgyF89lH2rTwcyYewBI4JOa5mxM
 H1RNwx+3BROm74c96gATBJSh73aTais/hJYHcFO0/P3ckTN9wfBOQ/c82iq26k01/fCBgRD
 NW2caTQhK3RRT9WWvUrmA==
UI-OutboundReport: notjunk:1;M01:P0:SNHQSpM8CXY=;XgNTzRoShltMazW7T6B7tOHYxXt
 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
Subject: [Buildroot] [PATCH v1 5/7] package/restorecond: drop dbus-glibc
 dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- drop dbus-glibc dependency (dropped upstream since commit [1] - before
  restorecond-3.1 release)

[1] https://github.com/SELinuxProject/selinux/commit/252925ccdffc26b89ff701ae1ae92853b338b1ff

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/restorecond/Config.in      | 1 -
 package/restorecond/restorecond.mk | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/package/restorecond/Config.in b/package/restorecond/Config.in
index 5e5567b213..7f26b0a9d4 100644
--- a/package/restorecond/Config.in
+++ b/package/restorecond/Config.in
@@ -6,7 +6,6 @@ config BR2_PACKAGE_RESTORECOND
 	depends on !BR2_STATIC_LIBS # libselinux
 	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_5 # libsepol
 	select BR2_PACKAGE_DBUS
-	select BR2_PACKAGE_DBUS_GLIB
 	select BR2_PACKAGE_LIBGLIB2
 	select BR2_PACKAGE_LIBSELINUX
 	select BR2_PACKAGE_LIBSEPOL
diff --git a/package/restorecond/restorecond.mk b/package/restorecond/restorecond.mk
index c0234aadab..71cfba84b2 100644
--- a/package/restorecond/restorecond.mk
+++ b/package/restorecond/restorecond.mk
@@ -9,7 +9,7 @@ RESTORECOND_SITE = https://github.com/SELinuxProject/selinux/releases/download/$
 RESTORECOND_LICENSE = GPL-2.0
 RESTORECOND_LICENSE_FILES = LICENSE
 
-RESTORECOND_DEPENDENCIES = libglib2 libsepol libselinux dbus-glib
+RESTORECOND_DEPENDENCIES = libglib2 libsepol libselinux dbus
 
 RESTORECOND_MAKE_OPTS += \
 	$(TARGET_CONFIGURE_OPTS) \
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
