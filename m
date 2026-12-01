Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4733B606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OIsW0BjM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPAJO/m3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B1C360891;
	Tue,  1 Dec 2026 02:02:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sscg9uUyzjqL; Tue,  1 Dec 2026 02:02:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1D00A60884
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090524;
	b=nlfc/8PRVUhGlhSX0SoHLzx6b5FsRJC50m6TXSAkEXk6zS0bWx5ZQC3c2AToRe6SGwP4
	 tLomcdUoRZGyfZqJbxEcZimjY7wFCO/pjcELG5sTt365NYoghrdhWWJVr3cm77WsRusNJ
	 0tJOV//GujBuQMvgZ8/O7oJBx1RR0SUmB/qg9RBubW12V7+5k8se2/gFgpku3bj1Hpo2x
	 7P9ShP+5t0MrgC8q1n5Bh0F33IZ3kxzFf2Jje8CFG0mHZOkSXOFkJPjf2MZVazS3GnVtZ
	 OPk2G4Lv6ttEgUQKbAptSOEym5rthX7sewQaWqlXyHCJ4H23dBXQN918mqfJROa2dmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090524;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uz54IklWB08rMxBZ3Jday6quagP9ZzhdcqiVxCTL4iQ=;
	b=e4qkMu8+KBHb9xDqWRWLdO6AKfWFMUYW0jB/fNCul9Kuu61zvWs3s51yyfSfbSAkpqOv
	 10UE25AhHOo/zoNkv8youkjZTDhtkG+3MsqsEzPpbaQO/Sijnpzvgb6UgeShZNzQFsqc2
	 7rD1UTukmm1i7inU7O1GIatB1RU/V4MsMVEU0xR0yQQxj4smH0X1OBnkcHvphgijvRFnc
	 jOHyLrcuP+u6CRElNs6Y3MJ7CTV09FmZoPezjv1inL7vyVyI7G45Pj+IJk/rWsnVS+IyZ
	 xxsFnFFHvWg5d65Aby71t5Nq8munM8qVA9SIFXVhdddEOeL6NM1rw7ZyuIbant1SbVg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090524;
	bh=uz54IklWB08rMxBZ3Jday6quagP9ZzhdcqiVxCTL4iQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=OIsW0BjMuwKtgtdcLRPpmni19BRUdi6kqhosGR691Ih4+MXRSrNQJtlfrZQiXxgB/
	 Cre/gMklrJYglfYQAbRNJXVXy0ivlwhj6q6LLw3SiQsUrB/LgudlGGvTpgNZPobSa+
	 RjA4eS4nbLkS9aDKepvRYrxPjN3k9mlp4zhK9s7e8RegQ2URNz0Xu33K7o1yocGb6+
	 ks3Vusg4/joVLUV4SsaM9jmwXKocwxxuJrBPC5j6yAhmnr9E4XUt+kKpf791O3uQUs
	 pOCVoRScyZddrnGL8GVyDiVTJEY0uuPrrENnFYLuAGQRsfzbHU54uFY95Fb9I3QqIw
	 osRMxcz7eTUrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D00A60884;
	Tue,  1 Dec 2026 02:02:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B3E57325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9A15A40755
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gClzajo-W_c2 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C059D4074F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fPAJO/m3
Received: from mail-oa1-x31.google.com (mail-oa1-x31.google.com
 [IPv6:2001:4860:4864:20::31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C059D4074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:57 +0000 (UTC)
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-4d3796f9f13so1439580fac.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090516; x=1796695316; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=H520RFzCUALJog3lYu414MyGU8BE3TYxwfNiKam/7K8=;
 b=fPAJO/m3Fki15K5zU8lOoL6HioodXHmOqm8Ti+NaZ+cBiPSrvebMcRPYdACDkZdZ0+
 iVDjI+yDghaw7fkPocawgL+RdMiNTNwU7cluVkiP01EjwXlFmRX+TJ1GYm2cG7+RwKlX
 +EZx5fxdTHLXxMXckH03dSTol30+cRi/MVUrWLDONWAVnQ1LGdscrul0OLBu7FMzuvCK
 XELwl3tKiA9UbN5/1EEc/un1oaRydT/XJ6zMkKr/PtOpuoJDSmbRFLQksRqk1Xfx4hym
 Q8/qxFH7hkovoEGpFy66/n4uMbp5Gw6Zq9N+NG05y8rMTZ9gGIszlWSDVaV/xtoK1WSb
 iYlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090516; x=1796695316;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H520RFzCUALJog3lYu414MyGU8BE3TYxwfNiKam/7K8=;
 b=mRKgcdcNsLjGgUWqKCIoLDFkY6WOc2YX5FUpSWyNQ9WTnnkUrUt5pSYq5GfLs64ne7
 4c4AuwMQsKKxG7C7DMyxR8wu/UDFRfDJqQnFMj7sVJ2OLcbov+Odb/bIiqL1YblOVJZK
 zHhyz/z3VZiv0ybEr99wv3dZExFzRARHb/dAm5+FxUp5jFB00WaBG0JvjSp3MJ6M/IOU
 Xx/m2QbaW6EesM6e4JEThQD5yamCvGLyzE6VAGi/fSXc+QYpbX3fPUeXVq/a9mKXO9qp
 6UZMbYO7vjJjta0jKxRKhHV7aYX7EEhUE2R0LNZU+lRjIM9Lj3yk4PSE1ZcdTzT3aXqC
 Yzwg==
X-Gm-Message-State: APuU4Z9nqdLyfGWdfiWt3fU5qaSH1rkf7Rdav6uSB6ga1vJzgktgwmPx
 qJztO3wrqz520vg47Ck2qsQhe45BgCLD3G29tCk3tNTPn7yAPDAy0gXpzRB5VDEd
X-Gm-Gg: AZFdTZe+C3msPfLI2+AFAiGB4I9KZ81aBeO/wjyar98EuqvBZH96o4fKYWTGnf7Uv85
 4p3T9zxuwfkZ8gaQzI6UskIFJQvF/fX9sPXNzigu/EcfYazSpO8aemNXHCKoeRD668nj6xpGrQg
 iiJ2+Fca7j+Ef+sSX8acrvY94Fw+ll4ZBJ5WvlEQrbtJS5mDmTgzVLa+9VBGGlxwJ07GZ6EfxJU
 xepORHkWs4iZNVor9IayJahkT4DG4vuic+lZ0r5ENIwOl2ZsHIi3xsycQ4D2qoifti4Yfw1NYIA
 fu10OXi6wRg5yVl9ehRpN91ORR0gYYc5Cw7qI9Z5sDXaJ+AJY6buLux/FhnuKzJw7tXkr9D8s4X
 Jn0u4QAmSY+CPmLikTSsUH7msFkdvR8kk9451816YDwwqYBxyZKX07Qj+q9z76jGJ6DDwQpLrLs
 PaeE8WRE4IqUNUrSSM9M5ytrFKUwQClyHroJBzS5OvPkDsdvwDXulwR5mXx8QThFbidWbw2NAE9
 b72pTnNyaP8sdyrv3ea+g2+8h6lzULrncK8PaMIf2+AraWXlTybhq5ynrCfMoLXZhn7AUeygTQ4
 f5LwwQhV46mSI5wMXiUsiNNb6QqRdzJ/P2yHW+XrNzA4kujonm9IHeKGQDt16CNEXJqO1JvKQUz
 JutzAZ55bRYm1Jdc730oWNORDO7tENrMVnxeRH3+EHMDAcfXCT/kncESKu51aj6gdzP3qcFMjC+
 QyleElr/lKTDFwlN5W76EpEeNU+ily5D3c859+3GCKdd3eef1U7ET8GlZcMqktpacxPhq+OAw11
 N2Q
X-Received: by 2002:a05:6870:c271:b0:493:a703:8da5 with SMTP id
 586e51a60fabf-4bc7bea105cmr29840727fac.3.1796090516381; 
 Mon, 30 Nov 2026 18:01:56 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:49 -0700
Message-ID: <20261201020116.1873731-24-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-ipython: bump to version 9.19.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Philippe Proulx <eeppeliteloop@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-ipython/python-ipython.hash | 4 ++--
 package/python-ipython/python-ipython.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-ipython/python-ipython.hash b/package/python-ipython/python-ipython.hash
index 921e9db6b5..68125c1565 100644
--- a/package/python-ipython/python-ipython.hash
+++ b/package/python-ipython/python-ipython.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/ipython/json
-md5  ce98d6db5d3019576ff79b47aace5851  ipython-9.18.1.tar.gz
-sha256  6319c0f5372c196397899479e6db1783dd7937abae06815d1317e8d5d51aaaaf  ipython-9.18.1.tar.gz
+md5  d0042c47744f572d2e6e7b7eb642c945  ipython-9.19.1.tar.gz
+sha256  8d717edbe293adcb1b9fdeaad7ccfb1573f62d91bc10f0ae62604dbf31e6acac  ipython-9.19.1.tar.gz
 # Locally computed sha256 checksums
 sha256  8387aac32433e5b121c355aa9e6ce2b9a399da7edd59ab94b19d4f5326b1ced0  COPYING.rst
 sha256  e0e390748ed440ab893ca1f135a88a920aaf5409dbb90a5b427c75c5e51268fb  LICENSE
diff --git a/package/python-ipython/python-ipython.mk b/package/python-ipython/python-ipython.mk
index c6450f9810..9722f86d76 100644
--- a/package/python-ipython/python-ipython.mk
+++ b/package/python-ipython/python-ipython.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_IPYTHON_VERSION = 9.18.1
+PYTHON_IPYTHON_VERSION = 9.19.1
 PYTHON_IPYTHON_SOURCE = ipython-$(PYTHON_IPYTHON_VERSION).tar.gz
-PYTHON_IPYTHON_SITE = https://files.pythonhosted.org/packages/38/04/0d945c72d5b77527273ecb4c66aa2436de7a3b3bbe3da345bf053232b886
+PYTHON_IPYTHON_SITE = https://files.pythonhosted.org/packages/00/7e/26321a87b91702b94b62a8d90acdbff90d7d928e0216457c24a30dc25b86
 PYTHON_IPYTHON_LICENSE = BSD-3-Clause
 PYTHON_IPYTHON_LICENSE_FILES = COPYING.rst LICENSE
 PYTHON_IPYTHON_CPE_ID_VENDOR = ipython
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
