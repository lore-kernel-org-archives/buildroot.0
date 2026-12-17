Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BDAE606A329
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 09:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TXZl/URt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=fG0j51TU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7939F60E9C;
	Thu, 17 Dec 2026 09:06:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h0gp5itVP5IT; Thu, 17 Dec 2026 09:05:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 792CE60AC9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797498357;
	b=jcoL9/l/5f/t/FQtH8N6Lvt2ingW1Mif5tmd5PaPBFh90teVhAL0X0eFR6N12o0BGi7g
	 noXQvOqDTWITm/Si20Mx1n7NEnf1lbBr+ZxizbCob1cry8R991Rp7cJAAqqOxxoOS7MdK
	 7VYukkmBouZ+bBIWiY745xyqucEYgOf3JhGtHlLvYJfc+jJQxjqOvuM0822CTuyVFwF/2
	 C5+BJFkXJYwNmw/ZnA2Wg0t4QbAIv1DYQu5/eHBbpZ3c+q4GnjAZcJevBYJIyxBF7Gd4W
	 YesHLZGncInIvhEVDu6nCgfPc+SRijCOoQzavD3Y7k/JDJQqOT5F7TxNNPRNN74QQ0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797498357;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1vbgcAjqfU8cVvsthObZ3dNbTsyatXiCepYL8d8uh5s=;
	b=J+tbyNrTvVX0YBAMBJzxtQjoFM862jfigzYLtJX3/dNr2VuGsXiF+8vEIFuGHmdkF6Fj
	 fZomBYtPK2qgdxPNoHEjwckuBf3Ooa6L8Jn4DJvJld/aaBj9duJl4rdt+fXXps+JjPp69
	 K+Yt9b8V8HwCxCErROjPQ1SXM90StaFDtvwv7cSV9nKxGo5+lTcLI7bIS0Ok0A50nD6Z2
	 786Qy5ZezmtrBMFVQ6dLRah2Yd1Vpcrd6qf+Idx9Lyw8+eGzuHpmf+k4ELN0eLmFCpO6k
	 k5JuzMVnq5gSbaWr6Y3QVE1X3VIs8ko5Fstv0lwTs+G+0aobNjfoQar1/+C0ouqJMPQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797498357;
	bh=1vbgcAjqfU8cVvsthObZ3dNbTsyatXiCepYL8d8uh5s=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=TXZl/URtDUS/clFqwxVyO0LsNPkh65h7sB4XXuKzVy4YwTDzCF//7vljOgCkfadoF
	 5LCk73ie3OnlA73O/oMkRyXsmK9uRdFvec8Iw8WH2iQxE7fKcJWysGdf+ZB31Sp81L
	 adzzeuEmk5aqsEC2Yge/82OqZWs4xTufcKktxtks1Edsk3BIkzZUPKME+KFmrQrsB/
	 ICVaPcPQJfc+/pqqXOra1UIOJNTsaE2ZsfOLqnnVC5FfZPhFok9h7erf83XgNpHBOi
	 oHgEdidMxL00RhXA363KMqNyyoGO5Jy0IkHP/jTl07mcq2vL9vETPxsc+sJrjBP1qH
	 q81DcbCMCQhyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 792CE60AC9;
	Thu, 17 Dec 2026 09:05:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DCD9111
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 09:05:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8386540F88
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 09:05:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id guuEJnEPIhp3 for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 09:05:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5AAC740C7C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fG0j51TU
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5AAC740C7C
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 09:05:53 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c516a192844so86967966b.1
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 01:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797498351; x=1798103151; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ppFlCg+RGeRkYod8t2fjnIshSEMLpAlwvBQwoC8VVW8=;
 b=fG0j51TU5pIQhG7zPei79yclcLVGJnZleX/sWEIS09BUHmliN3AVSkVfp5d38H8yg4
 NvAtEOFKR9kFjkV5yRZG8KdHRPAzzdnNd+PJy/sVcLH90x8oXMBowRDoHIg2LvDjRywX
 dQ6e/YE2n5pCKUnMzxusUNnsHPXLjkXWN3lNadu3eubSZ894qhC/O2rO11FJnMk310Jd
 27M0vVOMqtcme4nwrCi7Sm05SHzMqgZjdyamUqyD+zNyHvq6aUP2G3VtwAHoGj+ObD+D
 wq32BcmzpoPo/haUo0iIm2rAgVMub43VXhhbtnjo2HIpMtdryUym6BDluEJXN43fHr8k
 4Juw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797498351; x=1798103151;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ppFlCg+RGeRkYod8t2fjnIshSEMLpAlwvBQwoC8VVW8=;
 b=lB/yE0wWfClja3JL73+x572fpPrdVdg0AAR3BlRg3lEvZFyuzIW3yGuFSaz3dwVUGJ
 2fSZE/b5BhBF/zD+34+K/bSoljKSk6iiQIFCz6icyfIWkXyJLfWvpEsQ1iEjLlqDY+3K
 rUh5vBB1fvQ2j6kJGu6pA3SyQXC2ML7ZGfXlJ/h4pgJDdSSlmVVXOKDnxyz4pPrXTH8l
 HEoRn0jc3p/DxKHu9O4me/GnXgmhOjTSHdrdS0hfI7IhD+ZEvODHM1FwfEWYIs0bWPKL
 TQ3KcjW12iGx7dxaWQkCpHxPpkFWe7Nm9Enj6JC/O7lMVJ6wyWX8ZE9/wXmHGKkJam4j
 xUfA==
X-Gm-Message-State: AB4q+uHLR7A/EO6ePjUq5zEjtGJtWrtuN0makuvl5vWJ9FjJoqzDeW6u
 3elMUo4xe0fK/MBCj13m3Arwp+7yZNyFJqyfrKg/nmgXwmUR1GoiN8T+Tj66IQ==
X-Gm-Gg: AZFdTZfFXx+uMkkK3j68SF1ccc6kpqTWeNvL0bZCtnB7Z8sffhakybbz5Cvn8v7+Pnk
 JSS/SlWaXIpZ7b+c7hIBLMpgYuPsWpukNeQxgxgJuL/D6r7hDDu/+k2SE1UhVK2+Y9MTfUs/hs8
 IBwLogve5/oaBZ8woTC+lqD410FiMkFY4bFqoCi3GwIt6AW3yuRKsLS2HAyvQLiFbYPRGxgoUoE
 jjkRuTzSQz1o373+0v3Du2ltSyeYChz68DiYxiL1m9sTeHplyCzWd7VED27o9EPKwcSUeHVrdqC
 +A71MEIlxyPNFqkFQGZ53SJy+9hJELIUFHvRIqS4zq0hU+JJ40NSvBU7/V9TTdsV38d3Ex2MMnh
 HWP9gr4CHM405xgyvgdTeFsDD3FTAqtaKSjjWX0wTfqU4vxCWXSNxVGqTiakFaQwhMneSFD0Foj
 ql855qEaZI/aISy2bvAtVpmee+tnIPHa4kJLS9bg0wPnZg/6UsYwBYiVanv5xJ5NCbX7a1WE+cH
 vobAmLGmf02eSb9ujpYTNxjDN2fQDj2eoJPI6OY+QLcbNXhTYi7xnBaVeMtMB6s2VCovtcj2VCw
 66/Ltr7D4o8BEVnfnRmIVxeW0lNnGtghmEwsdaYH1kIud6vZZlN9bQegEoAdlRz/62TSsDYhVkK
 s/SqnemnODgyUksViA089Tb82+p0nVw==
X-Received: by 2002:a17:907:60cc:b0:c55:46b8:c9d1 with SMTP id
 a640c23a62f3a-c56a35cd9d5mr70484166b.10.1797498349639; 
 Thu, 17 Dec 2026 01:05:49 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e90741sm155765666b.29.2026.12.17.01.05.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 01:05:49 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Thu, 17 Dec 2026 10:05:48 +0100
Message-Id: <20261217090548.1504426-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pyusb: fix build without
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: "Wojciech M . Zabolotny" <wzab01@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pyusb 1.3.1 lists wheel in the build-system requirements of its
pyproject.toml, so the build fails when nothing else has installed
host-python-wheel beforehand:

  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Backport the upstream commit that drops wheel from these requirements,
as setuptools >= 70.1 doesn't need it. This fixes both the target and
the host variant, which are built with the host Python interpreter.

This issue has been present since commit 13b242fdaf77
("package/python-setuptools: remove obsolete wheel dependency"), as
host-python-wheel was pulled in by host-python-setuptools until then.
That commit is not part of any release yet.

Fixes:
https://autobuild.buildroot.org/results/63b5130e569ddd9eb7f3f93242f1edcc6c2064c0

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...01-Do-not-require-wheel-for-building.patch | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 package/python-pyusb/0001-Do-not-require-wheel-for-building.patch

diff --git a/package/python-pyusb/0001-Do-not-require-wheel-for-building.patch b/package/python-pyusb/0001-Do-not-require-wheel-for-building.patch
new file mode 100644
index 0000000000..6129d381de
--- /dev/null
+++ b/package/python-pyusb/0001-Do-not-require-wheel-for-building.patch
@@ -0,0 +1,22 @@
+From 81b675f1f6d31ab4e86ed549e3523b7329cc31a3 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Miro=20Hron=C4=8Dok?= <miro@hroncok.cz>
+Date: Mon, 4 Aug 2025 17:10:52 +0200
+Subject: [PATCH] Do not require wheel for building
+
+- current version of setuptools (70.1+) does not need wheel at all
+- older versions of setuptools would fetch wheel when building wheels (but not sdists)
+
+Upstream: https://github.com/pyusb/pyusb/commit/81b675f1f6d31ab4e86ed549e3523b7329cc31a3
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 508294e5..48647f2d 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,2 +1,2 @@
+ [build-system]
+-requires = ["setuptools>=30.3.0", "wheel", "setuptools_scm"]
++requires = ["setuptools>=30.3.0", "setuptools_scm"]
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
