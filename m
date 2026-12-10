Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAE8606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AzdhT/Oa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GV5/4Rbp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ADDA4812B9;
	Thu, 10 Dec 2026 22:38:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G4gVvLZSTsHu; Thu, 10 Dec 2026 22:38:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B509B81F85
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942326;
	b=c/+n3FL3KymgO7XSOtgaAwRJ7Hwk/46ZDPqeL5+XIQlpKSH89xRZXkE0uwZ0kaDkyZbU
	 T6J6fj9qn4GIPcNDHMkmkSrS/oIqlA6hHUR+A2NHKWb4x7kQMaPtNSiBPb/fr1DrKKQax
	 5FAS06/ubrOEGTncN8utNyjtQMIDR93e5NUqWgK9xU/pKrvSVcb9JWAIuqn+veh+8PXLs
	 CWZmgsjTBt9nLDDMACdaT4+/U9yC5DFZO9fP9OpuMtCMLlGbrpts2wAGzEfa2QYhNG728
	 4Bl6ByEGSgQa4r/c/UwlE0mN756vuIwtt1dIfiNU3znqHvt3hx6OqP28rF9yRe4d4lQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Z2rRIy9TMme+UCZPSZoIIYuFiyzITzIlOxZJPRqXqL0=;
	b=sbCuB4boIeaQkX/TlbE0Fz2youdf9hwsLqWyGUE58I1wmJTD7fFvyNPkfHBoHzsfvgtd
	 yvrvBV9e+RcXRnTc8JRhc769BSS2qjL8nbR80msviVsiTCsoN64xEVWEy2hBwirS0z+43
	 oaAdvxIdvjIC1eJHPtuhce2UwCEV1+JXim2A1+IpRoO3cD+wlrkfwWDvt+T55v4uXRAzd
	 iQ8RqJ6M8HVm1ATK+6GJXqXW2d9nJpD9IRyWKOtREZ8eqLAgmjEeIWA7VsfSwAmZh62Ha
	 j7oMyre1hmVi65N3AYoVzu4GmbfzR10M+jXgwV+DMV07Vkwl8g8TOLtkJEtrdf0wrxQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942326;
	bh=Z2rRIy9TMme+UCZPSZoIIYuFiyzITzIlOxZJPRqXqL0=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=AzdhT/OaVGbnGaCCfmmUlnYdM8ou3heX32COcRT1udN9HavBJR3FdHLl7T8H2yE9E
	 W4z2Vw20hPwwNv8FyJcWv9gfnec6o0l8Zqjfb5MdDcrg+2bW6ds+25L4tq5mPdQ+CY
	 yRWWqPdx9vRWDWZdTdqKD1ltL1DQQtQejFHaZZnQLAbv14cz7yKdf1hxDh8OPMvxkF
	 NYnKSCB0sPVaKyKf2QaBA47peFa1O1j2vFuPDht1c36mC6/6Qx6m6YJ7mqrTSqFR/d
	 7urazB8y6ZNwtAY6yzOWXwOexdK4jpdo+8SCpyaUEPnzIiYIc4Zjj4Q7ubz7Gru8Xq
	 QDdtsKPAKV/mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B509B81F85;
	Thu, 10 Dec 2026 22:38:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F6A1778
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 41D2A60B5E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VppMK8TsjbLk for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:38:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6652D607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GV5/4Rbp
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6652D607D4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:42 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-6e560e00a86so84591eaf.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942322; x=1797547122; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VK4h18t3VcGS2uZrBbKfzykU+ch7SHnz6mmfH+gCJRg=;
 b=GV5/4RbpFC35c5xJwX5I0fOIFv4RoIdMeKWC3s1j6MGTty1mZxHn0Ml6oW4WC1Tu4N
 peG03ako5ZH/Lc12SiH8DqomcihLhOyy6XtONwrW/aesAjL6rQTGjDLpCI7EyM3GEo7/
 LDKR5INi5YOdgHwLp5h2ySTZ5wBKtK2FHgYQ/+oKMuDtDKXkMDcjFxQYqRMFJrECzxJe
 FRD+QF+DgBKwvhk9z3EIXZYmXdN0v22VN8d0Yp5gYfwWmuGq9ASl/wKaIuzl314HXVoD
 egYIFz7QNRsTnYD3qPC1mpAQ/MCBDiBR5EKDH7VTEJpVe+AE9BcwbR1oVEfw8a6f9ec0
 dRqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942322; x=1797547122;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VK4h18t3VcGS2uZrBbKfzykU+ch7SHnz6mmfH+gCJRg=;
 b=PeENWwOzksZFAFNBTl9OdZ3xzKE17ErLX7IZO/5AvSLmW0iACr0LFFK/uw2vY2uUIh
 YbWv/2GXi/jULCtadWNpD7EyHLnWo9u6UtOLtQ3zwvgU4OsMFpEzQxR6A3j2nNov3Ysx
 iD/pbdlkKfUmyvDvvsp6+o5IoHOJZht34c5bnQ4D++rtCbd0S7ZZHUC6g+XiPkySGDvF
 fGEZOc0UeMK4trdk6EuXBTPjyptG4iZkS8ixZQuz3ZFXzT2EpWnkKiZk1uoJFochpX6K
 ivVOftlc9JYlsa8PuV1G6PH8fz54xK2FvYO99S4Mx8sJ+HLxO5Whr9YmQdm5iBVlh2+p
 sUbg==
X-Gm-Message-State: APuU4Z/pr07H0iVuhKjqOQWCjNxHEr+m+7HBjgAlzCiCqaURoscXRkzX
 gJvjrvv8t/uCrHwFCDVQFykGAoCGzIsZdNyrd5CE/by1SjACkie+cvkFhSfp12YkE6A=
X-Gm-Gg: AZFdTZdkgTGChfcR1hlX5zeUY3JkgFqT0ES5jXh8ip51tTMBEqC+20cyfvunQ2DtfFe
 St7Vj7Q4Q3XD3RRnTH++x0xAepIATwD4UhE5336PtMITXXRVbDqx/W1+TaYO81/eTYa85CxxJJ6
 58GXP8plXU0Beg76+vZVs1CzKYUhVFl4MijKk5dAPAlkvo/zRSQMaylewcSRh/Mxc5+mSvk4CGM
 T15MzwL02CQ+D9Jfbq/y7/lwF8ShkRW49Famjfcy1dHRD1yChGwtcsWZpz/qG833bOItlWBM+k2
 4HB2XmB4qxEApzIlvXFV6CjOnbq9zNSN8KRsS87vDeUcFeAXtAJKrdFPeB1iQuOqKyrFReMf0HL
 y1yg3mgp0M5GVB0Cxo06OG1OaZ992Lbqe7iYHxx+kFY9kaGiZseeNAsuxuR3V1wlKjDCyudic6A
 TBHwKBOYSbuxEGCF6NIAJRo4Fv6/9HQbO3wUo1PCRFZnk/QPduUa0AsA+o/qjpZVt+16fiNIcnt
 dfGV4oGnW9v4NibtBUcCbpYvKW9r4t4ji1VjsFhrUk++Vf2SspU6VRrd+075SLqkfdoQU/C22J7
 YJQFCbu22VzcPV7F/A0Zw7yff1fNQu468QKjpD9I+xnG4holHnUESehC6+3e2khp3Xm6tkFfatN
 2acOb0/hBLQUMEfIhSucKPi8mE/I/1tVGJjnO9kTKihERK0ESFeGZd5uQJ1+7sJSCTlsCNPU+Bl
 KHbwP1FHNWdZWNVbKl0NSun70C7WrSkjHfs6Vsp2oi8rZSKNtIzyrPY8HMgpxAbk3B2NKo6/Luc
 RjmDo/ZTiQcG+GDn7f8zjJQeg==
X-Received: by 2002:a05:6820:81e:b0:71a:f082:3c88 with SMTP id
 006d021491bc7-71c4cf038c1mr474536eaf.15.1796942322033; 
 Thu, 10 Dec 2026 14:38:42 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:38:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:15 -0700
Message-ID: <20261210223840.3536640-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-aenum: bump to version 3.1.18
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-aenum/python-aenum.hash | 4 ++--
 package/python-aenum/python-aenum.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-aenum/python-aenum.hash b/package/python-aenum/python-aenum.hash
index 9404b9ca70..a6f6f6ff82 100644
--- a/package/python-aenum/python-aenum.hash
+++ b/package/python-aenum/python-aenum.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/aenum/json
-md5  bd988607bd8bc8ee4d352b4cb33b913a  aenum-3.1.17.tar.gz
-sha256  a969a4516b194895de72c875ece355f17c0d272146f7fda346ef74f93cf4d5ba  aenum-3.1.17.tar.gz
+md5  8d2d35d5d1930c2497f07bd1d75509cc  aenum-3.1.18.tar.gz
+sha256  e02e12ea6606b5ff0a92a872933f4c22e9c0f51a43c436e97ae0eca3ee51c2c5  aenum-3.1.18.tar.gz
 # Locally computed sha256 checksums
 sha256  0db837e38002017b352666c83c8d3216ee5b9b2229375eb2cf4487f8c24e1f8c  aenum/LICENSE
diff --git a/package/python-aenum/python-aenum.mk b/package/python-aenum/python-aenum.mk
index 49cba84990..f3ca2ef2e1 100644
--- a/package/python-aenum/python-aenum.mk
+++ b/package/python-aenum/python-aenum.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_AENUM_VERSION = 3.1.17
+PYTHON_AENUM_VERSION = 3.1.18
 PYTHON_AENUM_SOURCE = aenum-$(PYTHON_AENUM_VERSION).tar.gz
-PYTHON_AENUM_SITE = https://files.pythonhosted.org/packages/07/e9/8b283567c1fef7c24d1f390b37daede8b61593d8cdaffb8e95d571699e83
+PYTHON_AENUM_SITE = https://files.pythonhosted.org/packages/ec/71/adf3afb47c6c5c239e120ac71f4c507c1abb6edf444e74d5abca931b5bc8
 PYTHON_AENUM_SETUP_TYPE = setuptools
 PYTHON_AENUM_LICENSE = BSD-3-Clause
 PYTHON_AENUM_LICENSE_FILES = aenum/LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
