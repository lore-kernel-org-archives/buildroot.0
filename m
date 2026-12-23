Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E79606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j5C3LTss;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GslCc7ig
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8048160B15;
	Wed, 23 Dec 2026 11:44:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FCdi75dDOL_b; Wed, 23 Dec 2026 11:44:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8949B60AAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798026255;
	b=NC9+sf0XfLuet9X/KPjPZzAsUK/ynsKRxg3k3DMe4RWrtWpSQLCsCCs1MqqsU/KQi8iG
	 lYVSvBtaJGgEwQrrnSxdBgNaGhQB11i+FC4qoWcOhPCb8KuRSIgtRDi+ZZXXBM/u3niB6
	 1yvC9SHgZc2zWZCgRLC6kiRPOzEkLhxAjwB3GOoNHEKhpOlmCegMuFushtsjIjIj+fXLB
	 zXduq6eCA95KiCiFJT9cYZ9G5Vs9/IQTADomFq6g5dEnzPlV1wpfWMsiW8eQvJEDxyEs3
	 dBPdYnFzjTteALNxImC9qv/6h+HcSfzM6ADpL+f8y0lqTH5c4/MGwmKd2O1+9PKWzag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798026255;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=skTkkssOUtagEtq/obcZ2rayZOYUhlDB5JWjSc27Cbc=;
	b=HdKMMWX4sr1YyQGiTUkMqo5Gm0PNnD7S+6/qhc5wMHijWycEg9u/2Hn61cJi1ZGXmJfp
	 cB0AyzKsA7pEinuWGukohIKJUZAsgy9IdHa30DkXFz07kHJkErnodAzFTK2pS3RjgNDju
	 Bd3PQEKymiutgmtnUnRM30CwfHSi7zGJ0EWXThgJOgYyKfk+0JTlArBvO7ahqEXa7W5Y+
	 SPA0/PWTz0L/1Hf5fy70Z6n4qjMjfymtmjtR+71YCkWCR5WWjiWMcFRV7YufxbntSmItm
	 Bf3gFB9RSZ4TfnTWeLxH6YrJMlmTufvsOTFyBmMx8a0bzKC5mLhVr5Bel6vyCG6n9ug==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798026255;
	bh=skTkkssOUtagEtq/obcZ2rayZOYUhlDB5JWjSc27Cbc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=j5C3LTssh3n6pDuFoGtBLV3mr1By64Oukyf3DUXGTWpbBYIeNeRqL+kH4Kt8GWJTh
	 tsa9jw1Iz5kvm+X5FrcnYTulCqMYafumcUxsmhVLFXKM+CaJh4TabuoNbfBKGbMoMQ
	 fuQTruDwnxEaR+oe8IODf0TcECcwv/Wg0K7/fsiRJhTTEBjemEVGSLo9LvIlluVgra
	 qEzAtGkYCQzRJ7Cvhecmv5LmT4UfoO+aHyeooTAiWLtrMVHs/UgT4LHfTzZTdcA8T5
	 TULs5nMtA+cx5/fmCAMlAYLf/pN7ipZxFEu93hPOzj02OtbpX3l9QqM8LUnBQL0f3l
	 DoPCFQEx8XCjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8949B60AAA;
	Wed, 23 Dec 2026 11:44:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E66D26C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:44:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CBFBD80A70
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:44:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nq_mOF3UanqB for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:44:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1D56A80F1C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=GslCc7ig
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1D56A80F1C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:44:10 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKlMx6en56VShgKlMxidmd; Wed, 23 Dec 2026 12:44:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798026248; bh=WnTX46Yx9W7F29I+ecCbjnsvoWsPgA8ChqfZuM/psXw=;
 h=From:To:Subject:Date:MIME-Version;
 b=GslCc7igleJs0nQAu/F9ueFq9yKPbJPxu9qUlKLyZFPiKoj6tsahbGHukDlYmYQVn
 KauiLyWlQwRVvmURkIyFfZvI27d5dy/Sp8NFPWxWLrvFWS1/ruJtKl4CmyM33OX6LV
 4Hrs1kH1+kCpvVD0PQbWSD+8E0+4Pfyce/NtP5ItIVBAzG6N9C54tlhIDdDnSj2V92
 T2XBG8/u89mq35ci73k0QJPLFBRYsyU/3ZQ69e7t5Rn00ZSvbw/oY6PtGrJfrUJOdb
 F/MoKc8ZunwUBGiNu9glWOhryrX2qLQitVdetq+coN8REO+QtCL391MK2eo3nUisa3
 t45g+m1fHBnrg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 12:44:07 +0100
Message-ID: <20261223114408.2525799-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfA5s4RNkKcxV3vvLLXrqjkEJwFRerEPDI5bFchyIbpd1xLPjITi4umV6/sLdaHaEjEIezIwNZZqGuJ8tuETYuCgdNPZqRIW3zXI5IyQujBzC0KTSCOZK
 IRKDmEiXkdMeIFVH4JF3F2PueVNvUoFeJxeHa9iNtx8k7L+S5Hhzz1tGlPQ2ZaiAfY4XF9rDvmROJaZ7JGFPA63kbpWz/BXcj9kkRvQZMut1C4t3A5jfD2p2
 +ckYL5hWjN0YdZPqiJLAIIvsPN9kAE3i5bdGODFCrpeLUc3pcgWsSv9Nbut5YBpfHAE6mPcPkArOGvd0EhwNIQ==
Subject: [Buildroot] [PATCH] package/python-grpcio-reflection: fix build
 without host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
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

Since host-python-setuptools stopped pulling in host-python-wheel,
grpcio-reflection fails to build unless another package has already
installed wheel.

Drop wheel from the build requirements in pyproject.toml. Setuptools
has provided bdist_wheel since 70.1.0, and grpcio-reflection already
requires setuptools >= 77.0.1.

Fixes:
https://autobuild.buildroot.org/results/ef3d419b03b8ef542da5123385cdd04220008ac5

Fixes: 13b242fdaf77 ("package/python-setuptools: remove obsolete wheel dependency")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../0001-pyproject.toml-drop-wheel.patch      | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 package/python-grpcio-reflection/0001-pyproject.toml-drop-wheel.patch

diff --git a/package/python-grpcio-reflection/0001-pyproject.toml-drop-wheel.patch b/package/python-grpcio-reflection/0001-pyproject.toml-drop-wheel.patch
new file mode 100644
index 0000000000..b514801168
--- /dev/null
+++ b/package/python-grpcio-reflection/0001-pyproject.toml-drop-wheel.patch
@@ -0,0 +1,30 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 20:44:16 +0100
+Subject: [PATCH] pyproject.toml: drop the wheel build requirement
+
+Setuptools provides bdist_wheel since 70.1.0. This project already
+requires setuptools >= 77.0.1, so a separate wheel installation is
+unnecessary and breaks builds without isolation when wheel is absent.
+
+Upstream: https://github.com/grpc/grpc/pull/44338
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pyproject.toml | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 5eddbc9..c9c005a 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -15,7 +15,6 @@
+ [build-system]
+ requires = [
+     "setuptools>=77.0.1",
+-    "wheel",
+ ]
+ build-backend = "setuptools.build_meta"
+ 
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
