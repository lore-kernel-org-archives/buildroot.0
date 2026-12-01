Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4A7606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bidrT6PT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XK9zK1hG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B59760840;
	Tue,  1 Dec 2026 02:02:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oPofllvYUdeG; Tue,  1 Dec 2026 02:02:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 205CE60844
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090534;
	b=UnNYp10Bs0FIv6Sr7cUG7OJivz96E2Lmkx4kuSHxeixm7dxYLI05ByKGEmFY9Qxb2/ye
	 AABb6N2gKSG3Q1M3aZRclcI1ysHYui29NX+3HJiRxPRMULzRWfFLQw6K1auTBQZRgR2ik
	 GYL3jhWxNpHP6mfcsGkIl0Tveruj1oybhfBDHlo1MlK/djTQWxnbKvQu8PpgGmtaRBxvV
	 /k2ULxWB17D9lB7qVhCchfi0AuyBu6AAtpUctGBljAZFMclYAa6FOYXScNppJrSeWbpeP
	 VlD20ivg3tcEqDUik+AMV439n8W4WZfhRW48JgPrDblcSQMyVnJjKTC5OXZdfYp2VzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090534;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LHpy+xLMBFrFCssbBvKOeUK9bxPdD+RTRtri4yqt9GQ=;
	b=HPspf1Kx8BgSjIChAA5NnodEUTUv7/y3XBpsxWtwQhTDfBj7n4RfZdBWnTubIiBQ39PA
	 sJT8xLl/TN4lxZK7PZHXg/+DbtHkyBWMvF6xtj4DSIMLrSCfpDD9/3jmAWAFBNuNykwjC
	 D7MImJu/C5RR9troAhmTdWEqQQu1h3sIIyQ5Cj1OElHBPgiKIoNo/a1qrT6/SMEajkg1K
	 JwD8QtjMrR5iBQZMGhQ+/oflpfV9ni0kL4+9vE6SuqkuCKe/i0Ry86FZbF/RnD3R6zCoh
	 RISh6ZIvsq3PPE/qRU2q8bSmA6W5FmwUNsEcEj+Kv3XOO2qP0yWC3eBoFwZgh4DqiLA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XK9zK1hG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090534;
	bh=LHpy+xLMBFrFCssbBvKOeUK9bxPdD+RTRtri4yqt9GQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=bidrT6PTZCapjtx4kmRdcZXZ0h9jHDdxYw7diAo6CnmjRWHUsiquN6eBy5S3IrIrp
	 NHLnyODFl1Y/4FzkHl5DFFJ+kl7anoLxN2rOp3tiuieaJLb6axGPZXWJ/gujBj9oLL
	 snnMBzKY3Q45RPSX65uN/E9P9jQR5SuC3DXZHwObu0DYw14GN00UyNVgEgC/R6ioX1
	 N/TNWuTP31c3b22CjGO1ELHuq/44UUlQsR8aAOdmeM7/XyvARg1jhSc+a/5fSANkXJ
	 JSoB0vSqBV5TgeVOH4UYvSKC5VJaLwtzw/MuEit3rG0DQxo8V2bSX9jHwwFStgryV4
	 rW41wNLlWgCww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 205CE60844;
	Tue,  1 Dec 2026 02:02:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 63C86D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 49AE2608B4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iZSOXAqMrp4J for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 42525608A7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::34; helo=mail-oa1-x34.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XK9zK1hG
Received: from mail-oa1-x34.google.com (mail-oa1-x34.google.com
 [IPv6:2001:4860:4864:20::34])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 42525608A7
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:07 +0000 (UTC)
Received: by mail-oa1-x34.google.com with SMTP id
 586e51a60fabf-486f013db83so3570882fac.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090527; x=1796695327; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yalWcHGKTkMKXdJnDUWF7RvOzpWG6FZaiUDg2+i3qWc=;
 b=XK9zK1hGzfyJK6KmtO3wZUibUVNkKyQrg6sYfdaFqeN4Xcbpe2FvyBG79xF+oIBgCF
 lUif0ngo7fCBdZiMNGXV7kZBOnlHN+1Eg+o7EGDK1eE4lsfrNFVhTO2nqWWaaaO/nElq
 dziIiTqy7FeF3T7MdTN87AqdoZmt8k1+mLtip5zCrr2g+kN5c0KcI+xrbyK2dZ/o1y2W
 SKK0U7pz2WMBxqfj/WLXRi/2dJfLYvIpJSSiMWiYYE3iWHSodAou7BhygRcWY6SVc+qc
 knzsVRF8fmxNCOL3Ih7EKZVUbk5/Irv6R/Jrqp/4ZVpesBdogi+LBO2KrK6rdKl3eNVr
 sEhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090527; x=1796695327;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yalWcHGKTkMKXdJnDUWF7RvOzpWG6FZaiUDg2+i3qWc=;
 b=vAP5yWMoqClwl6mu12CxzGcL94NvpqeQv9dWRPlHHfRI/wfxypFM7p+UUMK607oCRh
 /j3YgAoCRoJyV/hhD0C0Z44hZI7Ag9nPYBFjlgMnh6Ll4KFeA8ng4imznCZABH2wYr2s
 V7BQe35GVktCKSCSG/adrPNA3aodqdmVj98bhpzXTh7NfZbsJpkBtLbBHSu/La8jtX6F
 tWbW5Qm5Dc1/dCPMArZldrUSxXuK5IWe6fUm/pjX/+JCeFgM8RwY5cKs03DBbT50d9Kq
 IiRw8CXz+bhXdK0uIbHfvLiaoJ3uABDC62lS4tMHfSRpkPzHdwur+db0jpeuQ+hVrrDS
 IeCw==
X-Gm-Message-State: APuU4Z9fvxTw2ZWUP7Vo7ywBm0GdnzXuULaHzdQRJqBhcNrtoM1HIxBp
 0KNtonEscLcY8xx9InxcZrO8dBzOljt8yzcfrzX0Ps4cVz13Y5v1vQcIPRvUDQXlL30=
X-Gm-Gg: AZFdTZd+WI7vJkmtkR5Pc/azsUJWV+FzEfSyCL2Yl1+OouuWVSVNvakWq69SwVE9LBJ
 8SozQRrPU1U0hfG31nTXBMPk5uso9A9Z0S/ewgwj+99c4Spcpzv+EcNePEqTr96tqaS0zOOvH2X
 9FMPeFPEk226zK74HuDieaKPEDGvG0o6VvMdxO0jPJ4k42+d7HgxATxCysbjxYdET1AwWsG+GMw
 bqHDVSiKzPF7fZu0yWoKqecmQijO3xGLr/UJ9OuvLFeSsOQBQoXNEeawNk4Oe9isnZm5ZTLXqkC
 iPlOtjbWkTXMXQc5MNlriibbWzX4+kabrqviPBl6Bzl29ZuyDtVoWzQPG0kdqEdMFJudQiEn0U/
 FUXqvWQt/yQNJT8gClcWoCeAQMFcMXJA2X198twl37k8wJTFyju+ASv6LYHvDLeaK7ghBrmEos2
 fAEjWAOb5QPGFhrqEnBPrmaC5bF8ICYRQ4uWl+MzZGIIQcyXR/lW+bUwTHPV1sWuvdN7sS7a/SZ
 hlByHem5l1CnYjzSB800VXiDegDzPPVd9w2pXnnuImuOKx/h6dPoO+pYeyyvE3Hy5bDsqv6rLAe
 KWCG2N7LUBpOtONseIO1vUA2YO4WT6KEPXDJGWenwkIn3hkbhesoxHY1Vn7fVDX6CFtc+jScjfL
 hKBJWcH7NtzklHEaGxYDQ+fTPS7ngFAKKXIbzOX5fwYEbnLMn3M6R67FKQ+qDWqRLEXBXkldfP4
 Js0oKKLrYxBzFTUirgI7okc1/I/KcM7IhEBm5TyNmBH26680EkiRKVAI5QDXkogcYmUbBBmDze3
 MdbAMuyhatK3NLT4C2agoZoQQ==
X-Received: by 2002:a05:6870:4691:b0:4bd:2a50:140d with SMTP id
 586e51a60fabf-4c73e18a644mr23243982fac.56.1796090526399; 
 Mon, 30 Nov 2026 18:02:06 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:55 -0700
Message-ID: <20261201020116.1873731-30-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-markdown-it-py: bump to version
 4.3.0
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
 Fiona Klute <fiona.klute@gmx.de>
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
 package/python-markdown-it-py/python-markdown-it-py.hash | 4 ++--
 package/python-markdown-it-py/python-markdown-it-py.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-markdown-it-py/python-markdown-it-py.hash b/package/python-markdown-it-py/python-markdown-it-py.hash
index c9d6197cf6..bae96fe47e 100644
--- a/package/python-markdown-it-py/python-markdown-it-py.hash
+++ b/package/python-markdown-it-py/python-markdown-it-py.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/markdown-it-py/json
-md5  1b83a25193ec6c26c3ed83002419b51a  markdown_it_py-4.2.0.tar.gz
-sha256  04a21681d6fbb623de53f6f364d352309d4094dd4194040a10fd51833e418d49  markdown_it_py-4.2.0.tar.gz
+md5  9f2c91cc3f560a7d2518540c464851ef  markdown_it_py-4.3.0.tar.gz
+sha256  91a58fa5b72c71a40cf7177250fd767480d7a2bb3ac426ccfb76fb90305fdaaa  markdown_it_py-4.3.0.tar.gz
 # Locally computed sha256 checksums
 sha256  4a2260d6e2cd0f5a151a1e86dbfe7d3ed552b1e2beabf9941c1ba5c49cbce484  LICENSE
 sha256  792c48c5a849a15fdf9e37e8bcf9e6d1dd13b32b46c642a748a0a46a9919d473  LICENSE.markdown-it
diff --git a/package/python-markdown-it-py/python-markdown-it-py.mk b/package/python-markdown-it-py/python-markdown-it-py.mk
index b5dc1bd5d9..f2321f1e1e 100644
--- a/package/python-markdown-it-py/python-markdown-it-py.mk
+++ b/package/python-markdown-it-py/python-markdown-it-py.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_MARKDOWN_IT_PY_VERSION = 4.2.0
+PYTHON_MARKDOWN_IT_PY_VERSION = 4.3.0
 PYTHON_MARKDOWN_IT_PY_SOURCE = markdown_it_py-$(PYTHON_MARKDOWN_IT_PY_VERSION).tar.gz
-PYTHON_MARKDOWN_IT_PY_SITE = https://files.pythonhosted.org/packages/06/ff/7841249c247aa650a76b9ee4bbaeae59370dc8bfd2f6c01f3630c35eb134
+PYTHON_MARKDOWN_IT_PY_SITE = https://files.pythonhosted.org/packages/16/fc/cee2c45553c9a9bf77d8b0c391560c556d7ed756b1f0bb35eb5d48db09ea
 PYTHON_MARKDOWN_IT_PY_SETUP_TYPE = flit
 PYTHON_MARKDOWN_IT_PY_LICENSE = MIT
 PYTHON_MARKDOWN_IT_PY_LICENSE_FILES = LICENSE LICENSE.markdown-it
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
