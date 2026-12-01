Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A46E606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BA8Cm820;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEO4EVoi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 44B7280E26;
	Tue,  1 Dec 2026 00:54:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zfqffr4_T7bf; Tue,  1 Dec 2026 00:54:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 560D780E4C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796086477;
	b=gt4ortRSfAS7bCd1+X1BZvt01fape0maAmwHTYwsF0YdINdEvZ+ziu+pdRN402EomInt
	 Y/62iU7tNW0IdJqdnvstZl/kMOgoduNpqKs14FOaojWU4XMQfDC4/dfe28XZSNruxYSlk
	 6v/IoeCskxwianAuS2gSkyF+8jNR3tvGAu/ji907p1EL5ZMOgZIMSTd3pm6Yn0JjCYUuq
	 Tiib4kWGUloeypP6/qp/n4GeOqLeTDrbPi7mYqHr7svlT98u9I/xd7UoJe3jkHmmMpX7R
	 dAf+QvUfuJwMtYcm109gQCWgt+ohv2jORLb4f5IJ6WblRpw1wrjJqYPCQWqRpsUe5+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796086477;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CcaWHUayvNVwr+Mw82fLycUyhKLEHKsaHp1REQwFCF8=;
	b=ctvaiXfH7ZJdRY/3jNCzAro5O75ar1eMILkPKwFWuQmwroNiCvM6IdjRcATSIHHENvtA
	 fWJN/PD/1qiWyQxjUYHhGsuu7H1h8kfQCQfY6JRovtjLzSu4m6b18Kt22PlMKDJXgpEZp
	 5vrkRx+QkXA6NdUBATqkWXoWGRChBx1E6PYif+v0v6ACBxA5+ZyOq+pjpMKMfR+7NG6kx
	 hP1s/Ko3U3FIkpG9pcKBVlH7Cg0kxh/LnBV3tQjcdcD24fYVNPZixR3QlSR4nD3ej6sMd
	 +dq1yqmpHAugr7BhGpzD4ZEHwo4Vw9Q38+gT/r4Bey9uNvOWB2pSUSHSselg/jUHWKA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796086477;
	bh=CcaWHUayvNVwr+Mw82fLycUyhKLEHKsaHp1REQwFCF8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=BA8Cm820/lqzckwRuse9aNobqzBf7sm0JQp0zyopEJ1HjYsYBWJpBe6s3kUATeVua
	 4JSDKqoeDQvNSbqOun+PShCDocZmv6oM4BBuAqtNIvkEdxaEbCvXienRMZZNoASXo5
	 AWKpY/j5QVc4sJbDlKnP86IBDcpv7U5/p5T+A6NPkRXC/kPfzx1rpp8nVOrIectnRz
	 uVUX4FOrSa9rAVah8UN2X9ifTnPDfwjxwaq56lFbUVye+6lXD0EWTYh2/w8zyFlkSN
	 PygSN6/t7RqdOJPM0vVuR+9XZaY0esv7MDdhwrGbR4tdNoZCKbjqUGUXLYTwbNmSEF
	 BcopNn95HNhsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 560D780E4C;
	Tue,  1 Dec 2026 00:54:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 44CAD26D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2AF144009D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id duYlXk_Lt7nz for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:54:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2D7B640079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xEO4EVoi
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2D7B640079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:33 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-862b3938d98so5407807a34.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796086473; x=1796691273; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=g0t+r9mNf4pwSWfRz1f9MAn+GvlGuNKIjCvHQWqSsik=;
 b=xEO4EVoi8jIH24aqY48LJhh+82vTlmwbmEGuBpawEaVldz56tmxgaOLyw5aXgqvP5r
 /1bFynWsiQJ46ky5BoEuz0QxvCnvO6agbneCK94q1dS7Skh2BBgxXwzwOBdDV/FKv0YW
 E5XNnfUasb7rviGUlPncAuysVm9LFU5PFk240dwyvyUCXwa7U6DLl4ka8FyjSogUAII0
 8UeOadZyRunHy8IkBXPv4hjnRUD8sZTJJPsvLgtzt78U7A0Cs/ZjwA1OXsnA9Wri1b5E
 GmgO3wBoTtro+vFhrlQTFStiujjfLLRsuTLqk7xr0Kk1QKy94iOWHX6MBQ3w8d+ZVQdr
 iiSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796086473; x=1796691273;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g0t+r9mNf4pwSWfRz1f9MAn+GvlGuNKIjCvHQWqSsik=;
 b=guMJapMqLaBy4g0PqIoCFjTLNjBDOihpiK10ym7jEDiQqCMY2s2/LMH3SYAgvHimu2
 wlZv0063Ht7SfA5W1ZAUIh6Z3juterecYbg6MxAT5BcbqNY5gZdYo76SnqDKl0Rp2qVC
 Equfnl60C8snop77E7Et70qJRKwCzuMs4W8QiWoRzSnrvzwPNpajX0mg2X45ow3+nnyw
 NOB7HtY094a52ffUnejCwjOdpw7wioc1fhy4m3ks/95LnwC/Yko+7E1iE9Mk/38KfnVG
 nflu+ro26fQJt/OFfNAXfqV44Zd7nSU4frHk/QntSPSDGxgFlWi9361kMSckYe2/URDg
 KTqQ==
X-Gm-Message-State: APuU4Z9BAJ7VctA8YzBM1M2FP+yNPgHYF7WBys9NbdzMkk8PxDUEpZgP
 UQIlF0/gJwOKxeJ/m6hapZs2mCF2XCTAP8I+E02wuHh57dSbQ66xj6tWPR+Nim6c
X-Gm-Gg: AZFdTZfL4zMYrGsDh+MBZp2Kc8aNiJBniF3VWoc9cMvKYol3FNQhyHeM3/YPXL9b+BZ
 wci8vv/LPAlksDN4mM/zL16vSF/rXX3TmGx8MgtStLbOFzTVsCOMpQ4HBBeRlkovXaj0nC+OkUi
 5Y6dU/le4wQ+H3tkWNpI75tU2TGN8mCCX+b28Feq2YNmUQDxB0fH3W50MJ59YY8CBev/uqvpVGH
 ijODht5uWRX39/bhP5h5/ZCmZoghTtiINza2sWod+g11oI62k4mdcrixHaXRWOIYo9yGmypZmgc
 z/Qv3C7pzTgVwY6x+PUHQD/Sjay+KSpFi0Rf5x1mOj0ePIItm898BIxLIJ9r01LkCmSsBZTaVDw
 +T3pBTnC6rxv9aGw5IKkZ9o2iW0f2GcDTvDbBkrU2JB/V+X4CsBf5tamR9yLhPB75I5DJP8ltKc
 r71lEmcQxAIHxjWfLUiLnZAbyQ0+8iJ5SXJSl/H4Rg73mqXTTRv0NkJy+k0t/o/rl2cB2XR/ZAG
 R+7hvR2So4jqO3Gsw3oMVCTSFNmWk5RbX8YukxN3EY6V91UU8XNyQK8Q+AKekTHnm0ZDlpV1ZaK
 TIK/8VrZ8Q6M3z1Vn4uehgaseWeNXDFhrypmPLEydWeq4GTihKtPwo7RCU3RMoIpHHKtjdOQoZK
 GuPFnQmdrAvBAzwinS79i7dc0HIt3o5BjZ22RuTgleOsQD7jIMsp/+WI/SCPyRXwL+TAVO6z816
 2qC6kmybgRIBjjbpxcEhwUnOHy5N3Wo6zVv4hwrGLr16dcXtHIT7YdWc13ITww8nBVDhV7rlgHL
 jYR
X-Received: by 2002:a05:6830:44a7:b0:845:8d86:9f7f with SMTP id
 46e09a7af769-86315622239mr37216499a34.8.1796086472995; 
 Mon, 30 Nov 2026 16:54:32 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168bdc75sm27044360a34.8.2026.11.30.16.54.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:54:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:54:17 -0700
Message-ID: <20261201005425.1554017-5-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-urwid: bump to version 5.2.1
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
 Christophe Vu-Brugier <cvubrugier@fastmail.fm>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Urwid only requires typing-extensions on Python versions older than
3.13. Move the runtime select to python-pudb, which still needs it
and previously got it through Urwid.

Select unicodedata, which is imported by the edit widget.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-pudb/Config.in          | 1 +
 package/python-urwid/Config.in         | 2 +-
 package/python-urwid/python-urwid.hash | 4 ++--
 package/python-urwid/python-urwid.mk   | 4 ++--
 4 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/package/python-pudb/Config.in b/package/python-pudb/Config.in
index 2bdd689121..4f78b95307 100644
--- a/package/python-pudb/Config.in
+++ b/package/python-pudb/Config.in
@@ -1,6 +1,7 @@
 config BR2_PACKAGE_PYTHON_PUDB
 	bool "python-pudb"
 	select BR2_PACKAGE_PYTHON_PACKAGING # runtime
+	select BR2_PACKAGE_PYTHON_TYPING_EXTENSIONS # runtime
 	select BR2_PACKAGE_PYTHON_URWID # runtime
 	select BR2_PACKAGE_PYTHON_URWID_READLINE # runtime
 	select BR2_PACKAGE_PYTHON_JEDI # runtime
diff --git a/package/python-urwid/Config.in b/package/python-urwid/Config.in
index 573d71f1c9..fa4027b3f3 100644
--- a/package/python-urwid/Config.in
+++ b/package/python-urwid/Config.in
@@ -1,7 +1,7 @@
 config BR2_PACKAGE_PYTHON_URWID
 	bool "python-urwid"
-	select BR2_PACKAGE_PYTHON_TYPING_EXTENSIONS # runtime
 	select BR2_PACKAGE_PYTHON_WCWIDTH # runtime
+	select BR2_PACKAGE_PYTHON3_UNICODEDATA
 	help
 	  Urwid is a console user interface library for Python
 
diff --git a/package/python-urwid/python-urwid.hash b/package/python-urwid/python-urwid.hash
index c9dd8be04e..b1911e2bad 100644
--- a/package/python-urwid/python-urwid.hash
+++ b/package/python-urwid/python-urwid.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/urwid/json
-md5  fd2c6a87a26c1f753f30edcc2047a27c  urwid-4.2.5.tar.gz
-sha256  a1fea3a551953fae4e6b727536334233bbb8b88c45230bc91d9751b402a8c16d  urwid-4.2.5.tar.gz
+md5  7f08fdf0c0cb70fba25d859d9f15dccb  urwid-5.2.1.tar.gz
+sha256  7d2d38178e98ae76e1073795fb60ae89979a96d9d036c1cfac2c514f208bc367  urwid-5.2.1.tar.gz
 # Locally computed sha256 checksums
 sha256  36b6d3fa47916943fd5fec313c584784946047ec1337a78b440e5992cb595f89  COPYING
diff --git a/package/python-urwid/python-urwid.mk b/package/python-urwid/python-urwid.mk
index e60bca01d7..48cf117944 100644
--- a/package/python-urwid/python-urwid.mk
+++ b/package/python-urwid/python-urwid.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_URWID_VERSION = 4.2.5
+PYTHON_URWID_VERSION = 5.2.1
 PYTHON_URWID_SOURCE = urwid-$(PYTHON_URWID_VERSION).tar.gz
-PYTHON_URWID_SITE = https://files.pythonhosted.org/packages/3a/df/eb5dcbdf1638c38618096382b4a30b0423ed7d2aac97fd9469b51d6de43f
+PYTHON_URWID_SITE = https://files.pythonhosted.org/packages/85/eb/ae77bf53333a2c63cc6d321a6fc08fa8a0a4b9cb276042a1e7be8b21a900
 PYTHON_URWID_LICENSE = LGPL-2.1+
 PYTHON_URWID_LICENSE_FILES = COPYING
 PYTHON_URWID_SETUP_TYPE = setuptools
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
