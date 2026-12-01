Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98AF4606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WabzAffI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWyrE6gg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 71E6681026;
	Tue,  1 Dec 2026 02:02:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 36h3F0H1deo9; Tue,  1 Dec 2026 02:02:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 87C0D80FA8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090527;
	b=W+RRlat24OSjzUk1iKlMPmdDueZw05UEdf0hQyn1f0OTvCSqvCkQsG06ILsjWdojtDzS
	 fyvXsZHdm9k6SJttv+C10U/1q2XkiQYVeIyw87QiE9vL9Z49Xl5TJKHaf5OBb+Cd55eWF
	 lLxgFjeircdJo9lRx6g0+fi3OdZQQlC70FDy5X54fIaRGaQJNQvi8eoD7m2VXMZHIUT+s
	 p8RpD8JOW+JAxQOIUcaOMqJ0F2cKzmlAOggpBlle40yBoScPUd8TpFvUIDp6h5SzA4cmV
	 Hq0ZKN/yk2QsyhuBzrzrg2QY1qqUSfGSBBPzOgFvUDFzYn1HXCUSCG5LiWgVgtqrIDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090527;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tW4nmORJahbTc/N+lTUC/9ynPErcmiB9pY5/sAb3vzo=;
	b=UJDttYaORhF6RdMKEQT/ao3JCwcgdMOjbiUHGYy8ie4Si8o+D2MS3nfuTQoOf5lw7c1D
	 Qq6XzWxpcAZn7J/3RYiHmTLOQLHJP1Urv4Fkxve0yb8hgMzELGzmD6prvuJ353A/2XKTj
	 6/Sl7T4+OrQebKFpbpnD9x/tmpVKd3FHsZKudr6ifo12LxPgHPXaRoOeZWv2t80e60E4N
	 M7QLkTMwOKtcsL7zZs02tUhnyJ6mf8VhyjFEl/gtLH6BINI0qGnIQVZURbfiqzNcDmpS3
	 ckvyy5r2mPKmuJLNLT7ub3QHbtHzjyDP2OSdX6myi4a7ylNqREI9IPDWY/XrKRvDSHg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090527;
	bh=tW4nmORJahbTc/N+lTUC/9ynPErcmiB9pY5/sAb3vzo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=WabzAffIdVwIb8pYu6wUPmEBVlD95VMvexSUWGCQI2jJ/R14e+7qUWiCik+hXOYIP
	 hBy31CVhQaXduf5CMeQ9jGXaRglyzWoyeYWtbVvFSxXJklTO3hskYmAKrhQVG5iqMa
	 wOlouwjs4ZI0e68M1RDLw8RNaKGxW8eLDicHHMVo0eo+yRPvzM74CsFisuvAzdCRgr
	 8AG+Newwu4RZb3RZYwaQDpzxc4DqmR1RjZNtgZlphEsmFj4JNBhioFhQ9RMBURnW7y
	 636p/FMUNr1DyL4QuHOgmOWlBPOr1ysrk/M+4iqG4xOM2cGqMk5koOsc95JKz5ZOGG
	 7bG/VftEgxAYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 87C0D80FA8;
	Tue,  1 Dec 2026 02:02:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AE219D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 93B0E6088B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QrpMt9n1ay9l for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 68C3E60881
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dWyrE6gg
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 68C3E60881
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:01 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-6de2f213b7aso4609927eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090520; x=1796695320; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=q3VaXtHA++QgQquW5GP0sT0fSYtcRl0TvCRxbvvLzjk=;
 b=dWyrE6ggFIZ2SFf5Y3w6X44wIKQLJiHApCP3F5MsZNvn+illf9jdZWB5Kfkl1MSTW9
 ZG0UKFU4UETD0Tr020NsFPiCIlLOZHlwfmUIYggZ6Nw+/iRQqMIe+ybBtQW/F06HZLWJ
 5BPMjm/46D4MWTREzom3RLbcNY3sRGwsnbHPiJoHLy3RtyJsDRa53eqCJxR9JrTknImr
 HwwNUiRNfiAZNodjtZfTs3bREcP7+SQgST2ML3swgS06r9rS3o6uN2UjzILUvnTkbepX
 GLBNn6845l3N12GSV6tjiSB88ruisecNh+3byyfYw+6pT7JTlI2+kt2QySP5dnzx1L3D
 cyBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090520; x=1796695320;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q3VaXtHA++QgQquW5GP0sT0fSYtcRl0TvCRxbvvLzjk=;
 b=Apy+E8Ie7Vc6yFaG12LO+aC+XaeqofMYdyY3RcV6bzGZ4ebDt/2/H2ly9uK46u3l6J
 K1pFZ5/NBxw3eHvdt6fKZP5yer0dPV9ldEm6AEve6ky0NijUlHbhi/Qn8tUZ0+nUM+5t
 yjq+pSq4z6nU9MmeW9cUmvi4I4/pHGyCuOnRL7/yMsYKGKoBITclEpsogWmtDPBmBPtO
 /DdEeh2VhqBleMdpjo5eFMtvkxQIMKcouvCXH4d6+IUA7D4BeVOdTGmNQemlIYmJ0iZ8
 DPHAjVKTkXva4mK2iVOptGzHpBzHrr0VvtYYsOFcKL2lnpyWMnXYDCvAP4rt3IzJg01F
 tsbQ==
X-Gm-Message-State: APuU4Z/uTbJ7yS1cDjJ0Cw/4UCoC+8o+tM1pGdCb69i6JkDAhX3tmjyM
 Af9AvnLdj2Bzc/3atu/wnLY1yIMaA94F83E8RSCBo0Bzo/dhszp/0ifHXwQMRMm7
X-Gm-Gg: AZFdTZcxhH3++sq5g+TQQaDL09EVm6kDdP2henW8HtfE9Mrx5BgPy5xMt8q672X5QVs
 0ggDh7MQtFP8CUE2MmLStuwpaf+Vz1INJBKx6jMYUXG6oYclPUEvnpqV0qOCgwV1g3eaHZlptpD
 NLRZl4og+aowZuidTaHitjj3HKlYVNdagCtX68oIBUDiNMd/0o1LddI6kkabiFSZXxBXbBtHekS
 HUjSsLd/tuf3bHmxcIfF3oqSzTJDuT+6BkiYWTLmDNBZsyCX9Hci54YPW/Ui0pb39jn8VcwpETY
 /e6d4vi/OHYAs8whlJG7zLqOcuMJymcwXV0gIoMKYNYD6w7xOBE4tCKsLblaFK/CWbTMEOMtA/E
 xwXhauFbO+o+dNImJwetpNcNmQHptHG4saexjB1UMrFuJ1zRChIuOpsOsMV0HlwAYZUY27GZ8Z+
 sAJbHwr7ezDKe9B18nmzatLkecSYEIWhWd33FCxpbmO3HH+EZnvnNgQ6q0kkC1VX81TBDuQuA33
 +ChxgaBnwt5jlGot3D0Dh6lY9Ot+CtiPLp0G3+SariuUJO2io3FHzJ7Nni2EPpvp0FCDXEQqjD5
 Z3hm1+0PKI7jpjYQPfZfQ5QO5wRU2qHqGkC4+Bp9Yrc+7Mx9541R7qEUPxjP3ihOkTVO2w5P9KL
 mrXnEKE9uUYpVdFko8iPUyqHzkVGrAdNrEus0+u3rZbH/WZj01CJbVu8GPRSR8cGoYuDhXMJujx
 fzspWiFTMhm++BHAxe8B6n/A7sxIR4skCRzSbslEbp5NHRzjdUvgQqnzgBpkcuUgM7P4670D3du
 rQx
X-Received: by 2002:a05:6820:4288:b0:716:d143:46b5 with SMTP id
 006d021491bc7-71b39437adfmr24868671eaf.29.1796090519943; 
 Mon, 30 Nov 2026 18:01:59 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:51 -0700
Message-ID: <20261201020116.1873731-26-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-jsonmodels: bump to version 2.9.1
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
 package/python-jsonmodels/python-jsonmodels.hash | 4 ++--
 package/python-jsonmodels/python-jsonmodels.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-jsonmodels/python-jsonmodels.hash b/package/python-jsonmodels/python-jsonmodels.hash
index e417f0c236..58c4e7f5b1 100644
--- a/package/python-jsonmodels/python-jsonmodels.hash
+++ b/package/python-jsonmodels/python-jsonmodels.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/jsonmodels/json
-md5  510866299b5082340e4bb0473dba8b7e  jsonmodels-2.9.0.tar.gz
-sha256  45d17aee2fbf28e0689451641cf97d41f8321266254f024e20c9f52088fb3bac  jsonmodels-2.9.0.tar.gz
+md5  cd7f18cab69edcb4c38c6642429c9c22  jsonmodels-2.9.1.tar.gz
+sha256  57a7582071f72c507ca40d53812f7588e2d0c13f137c0529d3b1a836b57fd544  jsonmodels-2.9.1.tar.gz
 # Locally computed sha256 checksums
 sha256  3b1219763eec6924ddd4c4d61dee6a53c5fc9ab62707a9ad763ee363d3050cc5  LICENSE
diff --git a/package/python-jsonmodels/python-jsonmodels.mk b/package/python-jsonmodels/python-jsonmodels.mk
index 5275f215f5..de31db88a9 100644
--- a/package/python-jsonmodels/python-jsonmodels.mk
+++ b/package/python-jsonmodels/python-jsonmodels.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_JSONMODELS_VERSION = 2.9.0
+PYTHON_JSONMODELS_VERSION = 2.9.1
 PYTHON_JSONMODELS_SOURCE = jsonmodels-$(PYTHON_JSONMODELS_VERSION).tar.gz
-PYTHON_JSONMODELS_SITE = https://files.pythonhosted.org/packages/8a/8e/134dfa6f8cafabfcf406835fced78ceb95d1433bff9b375e34ed08b2775b
+PYTHON_JSONMODELS_SITE = https://files.pythonhosted.org/packages/f3/b8/b637379262bc4fdf55c1823899403bfd31b6c6ea12a0f309d4116ab44ecc
 PYTHON_JSONMODELS_SETUP_TYPE = hatch
 PYTHON_JSONMODELS_LICENSE = BSD-3-Clause
 PYTHON_JSONMODELS_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
