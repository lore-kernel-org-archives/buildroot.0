Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0BA606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 10:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DIn6QZMm;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=trabucayre.com header.i=@trabucayre.com header.a=rsa-sha256 header.s=mail header.b=KvODsLHp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8D5284064E;
	Sat, 26 Dec 2026 10:15:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ExA0doQ41LbN; Sat, 26 Dec 2026 10:15:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A40804065D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798280150;
	b=pVHv+1Fly/b3cHwJfIzMxwejn0bpbDY1hh+O89r6pqWqsCRVbgQW/N7BvaIx3KC82B53
	 kf8u0Kd+b+YuDJdfX2SGXw8qkonFs5uYgALbgK7bVWA98Wd7+c5YWA/Kh41goBDRUJvTt
	 337jCwbS+gl3T6M5voWPdKzLqT7fxY0JM2oLXi5rWaJakbdgqyibpyYgG3YoG2K50HRUq
	 EsqoWnRnn98LW+HNWPrgq03guP0tccIWGnvBdlYUuV0U9pA7rB5hdATs+Kzmoj10dP1NN
	 vBKt0zYPITnBUMHeh0XjREqOGTNUva71+SZTgQBb2EbODsfNrIigIvCUX0Xg+ppGWiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798280150;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Date:Message-Id:X-Mailer:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PeOSLTCZXdLyM8jfZZn6SZUrTa3HQXQVoJ0f/TY5KUo=;
	b=euxwNRFXAzHST7Z6504l0iCRuE9yz37AeZqT3V52OsTJ/FbAT92vMX+OhS3/h+yhIK75
	 L8aB+TdmNxkNqEQWquWU595CdkbK3/VzK71Cj+NybZjleQNWbd3PoN2ohzyXd8l6js38/
	 Nr3dAeG9FlX+YiIrZpzZSbYmuXprzF8oFrCjhVf2GJEvj2J5t/0llu8Pnb+pXZaEcoqRF
	 Oyf6s5fCENCqLIgue5xeHor3Z4+ytRkX1f6uaPevyyYiULW9NTKpZzWLARVUg06QOFAUL
	 h+Mr085na2ACTbHpXjVaTkd9+yJQKRPYa3DBde5UThOKEq0xEM6A6IKczMQH7oviBhQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798280150;
	bh=PeOSLTCZXdLyM8jfZZn6SZUrTa3HQXQVoJ0f/TY5KUo=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DIn6QZMmtP73fOt2N+imAhZY1VISEjaRGIwG6IpcZE9DCwSdL9PdMjqDuKPOC0cyL
	 2tSW94xBPtnMSvNNJBE63S2wlaly9jf6PeqmV8aJ1U/9YDKqBgAl6DaLah1eN+FZBp
	 R2Mqyh4P1tAqPzpyQhYFiF+KHUfBSigyQjPOF4o0QYaM8KDfwkeMT7P3gJRGiKgwKs
	 SQmKfjwukuJz+9zeRS85dQPfEiezZg+jibqU6IZs6ox+ELWkKSr7NQVYF8D1tUJ673
	 vOQTjpths2xB1E/NC2MLKc0K52Dr/5H1SaCnnHU65b+XGnKoaO2ITqVV/eQNn8e706
	 w2qLYcf4nu7iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A40804065D;
	Sat, 26 Dec 2026 10:15:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C64B4D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C3C1160617
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S9QJ_nMddI9p for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 10:15:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E203060616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=54.37.254.54
X-Greylist: delayed 532 seconds by postgrey-1.37 at util1.osuosl.org;
 Sat, 26 Dec 2026 10:15:48 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=trabucayre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=trabucayre.com header.i=@trabucayre.com
 header.a=rsa-sha256 header.s=mail header.b=KvODsLHp
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=54.37.254.54;
 helo=kmf2.trabucayre.com; envelope-from=gwenj@trabucayre.com;
 receiver=<UNKNOWN> 
Received: from kmf2.trabucayre.com (kmf2.trabucayre.com [54.37.254.54])
 by smtp3.osuosl.org (Postfix) with ESMTP id E203060616
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=trabucayre.com;
 s=mail; t=1798279614;
 bh=lPHBeFycZ04tM9DDyvLeKPR1D3mbgn1g93cmD8RqykM=;
 h=From:To:Cc:Subject:Date:From;
 b=KvODsLHpA8Zw+Toal+p/bd2P/D9YIMcV3R1MKepHLbzcj/uH9DbxVPGkOh8EJ3z7P
 7RJBk225N4Y9UVhaMZLMZMJfZ2RBV6obWAdhjPXR28KMzgsq/o9ktQfgk8YGkKm+xG
 DrWPIXiRwZhXemZudPiyrTIQG0eKvuUgY9+DlUxM+hdMVpK+3nut7HXlHen8OH3jI4
 LYShuRgeReJSgOXYdyTlc2g1KeVzo6wv2K8KPypZph/SfeI1w8UCe8RyBEyovU7iC/
 FP5t/d2MefA5QLXQskRkFTalPQOAI4oT4PErm25Li9jseFZ9CMnKzUrxZqnxPESxTi
 yziwMshOV3i8w==
Received: from kmf3.. (localhost [127.0.0.1])
 by kmf2.trabucayre.com (Postfix) with ESMTP id 99CD7160002;
 Sat, 26 Dec 2026 10:06:54 +0000 (UTC)
From: Gwenhael Goavec-Merou <gwenj@trabucayre.com>
To: buildroot@buildroot.org
Cc: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
Date: Sat, 26 Dec 2026 10:06:52 +0000
Message-Id: <20261226100652.189431-1-gwenj@trabucayre.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/gnuradio: added
 PYBIND11_USE_CROSSCOMPILING to avoids failure when host and target size
 differs (32-bit vs 64-bit)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>

When the host is 64-bit but the target 32-bit, gnuradio fails at cmake
configuration time with this error:
-- Found PythonInterp: /somewhere/buildroot/output/host/bin/python3 (found suitable version "3.14.10", minimum required is "3.9")
  CMake Error at /somewhere/buildroot/output/host/arm-buildroot-linux-gnueabihf/sysroot/usr/share/cmake/pybind11/FindPythonLibsNew.cmake:224 (message):
    Python config failure: Python is 64-bit, chosen compiler is 32-bit
  Call Stack (most recent call first):
    /somewhere/buildroot/output/host/arm-buildroot-linux-gnueabihf/sysroot/usr/share/cmake/pybind11/pybind11Tools.cmake:44 (find_package)
    /somewhere/buildroot/output/host/arm-buildroot-linux-gnueabihf/sysroot/usr/share/cmake/pybind11/pybind11Common.cmake:243 (include)
    /somewhere/buildroot/output/host/arm-buildroot-linux-gnueabihf/sysroot/usr/share/cmake/pybind11/pybind11Config.cmake:257 (include)
    CMakeLists.txt:321 (find_package)
 
  -- Configuring incomplete, errors occurred!
  make[1]: *** [package/pkg-generic.mk:263: /somewhere/buildroot/output/build/gnuradio-3.10.12.0/.stamp_configured] Error 1
  make: *** [Makefile:83: _all] Error 2

The solution is to updates the GNURADIO_CONF_OPTS with PYBIND11_USE_CROSSCOMPILING=ON to prevent pybind comparing host and target pointer size.

Signed-off-by: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
---
 package/gnuradio/gnuradio.mk | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/gnuradio/gnuradio.mk b/package/gnuradio/gnuradio.mk
index 5d69201db1..e0282826a9 100644
--- a/package/gnuradio/gnuradio.mk
+++ b/package/gnuradio/gnuradio.mk
@@ -126,6 +126,9 @@ GNURADIO_CONF_OPTS += -DENABLE_PYTHON=ON
 # mandatory to avoid pybind11 to overwrite variables provided
 # by gnuradio and buildroot
 GNURADIO_CONF_OPTS += -DPYBIND11_PYTHONLIBS_OVERWRITE=OFF
+# mandatory to prevent pybind11 from failing when host and target
+# have different sizes (64-bit vs 32-bit)
+GNURADIO_CONF_OPTS += -DPYBIND11_USE_CROSSCOMPILING=ON
 # mandatory to avoid pybind11 to force libraries extensions
 # with a name based on host architecture
 GNURADIO_CONF_ENV += _PYTHON_SYSCONFIGDATA_NAME="$(PKG_PYTHON_SYSCONFIGDATA_NAME)" \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
