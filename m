Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1E9606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WCkSU+Kl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0C96140441;
	Mon, 28 Dec 2026 16:54:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pzHRMHKoIPZA; Mon, 28 Dec 2026 16:54:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0EEB040448
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798476846;
	b=VuNGjhA4oYz1ukQfISLQcB2Wq1ovo+GrfVeiMtuMo2iLoE04I9gz38BNho5TQEIZ4CXi
	 M7B/ntSHysl8US+eU8MedyeiF57YZ/DpB/JQU3iVmXaZbEIlXtJrYWsHNumaY2yiuPzs6
	 QSRJKBZLZc0WaiFWgY8l4yLDaoAn1fsIaTRNkRcju3uE+X45SQmJK+e280/YfVa9I5dyh
	 LImlUhf7Ypy5NOb2+5n7SKux9XFKij0Qf9SFxYT9/TmknOLMguAOpotgX3BK5xQn5BCzU
	 FvA8V4GdAcK6kdvr5JWQtCq46LMcPz5NYbZQK4FYP+lpCrH7SqxwUVN2Nt6Sij3eLbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798476846;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-Id:X-Mailer:MIME-Version:Feedback-ID:X-Zoho-CM-AccountID:
	 X-ZohoMailClient:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=MB/s6JWMuELhaaiAw/7PNzerydddlJUeIKPKpxr9YNk=;
	b=WRcgXztQ/AGbiI9xYLx0TNHkiXWfdzcnyTtf0JOi2tJytDj2euIMIMnoxi1LGwPVvYMV
	 /OQihHZRtbNEY8Z/imPWoKpphIYCn+b2vpoOnDvWEppglpcAth7nGVHByn33f9r6+vNVu
	 ASxpnNy0GIkoDgICX3bCh4gG1ctgpw8CsNe128o85I0UEvqft1tcbZuj8MeeHFfSjA7/T
	 qThVn/iMzeY7tz7gSfL0gkObn+gWkk+dcMnjFx9vSD1RnqKNDl7rlLQC63thX1Yz5cd99
	 SeoH6SuxRzHKBE1KQK/X33e9PpBNXsNfjSuXo0sOIUG2ZQOeVLup1yniEaaIMH8nuHA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798476846;
	bh=MB/s6JWMuELhaaiAw/7PNzerydddlJUeIKPKpxr9YNk=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=WCkSU+KlGnetGxw+fdxtDn4PHJ/z71GuDI7X3Z9w1fJBimz6dlmCr1mbd4VWYyOeN
	 IGzi7Y8bewf3ilCsPeNSIAy2H8fGAwU9hTsu/bnNMM5YGHZumRa6iOXiUqDozC0U09
	 TndQckPd5LkhqAkgA1WijKW39gylt9qoeLxT4ouZJ32whdNVFGknYLe7lgNSG7Ha7C
	 n879BK/GfkcktTutZmqon+jQcf3dC6fgumkfZmbnq41xhHM+ICEwKxbSq7hJR5S3H+
	 n8L3RauqTAAi1YtaXbjS0t40ZzRgWqKHgM5/uxXDJzAJQV9fFiApnDM4oMfjHzNkA7
	 nA6qa+41f8tcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0EEB040448;
	Mon, 28 Dec 2026 16:54:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5970743
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:54:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3FA9540448
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:54:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aOKWssPw2GQy for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:54:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4C0B040441
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.91;
 helo=sender5-pp-o91.zoho.com; envelope-from=kingxukai@zohomail.com;
 receiver=<UNKNOWN> 
Received: from sender5-pp-o91.zoho.com (sender5-pp-o91.zoho.com
 [165.173.182.91])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4C0B040441
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:54:03 +0000 (UTC)
Received: by smtp.zohomail.com with SMTPS id 179847592987824.1635321345766;
 Mon, 28 Dec 2026 08:38:49 -0800 (PST)
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 00:38:33 +0800
Message-Id: <20261228163833.137317-1-kingxukai@zohomail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Feedback-ID: zu0801122794977076be7c222ab27cce0600007b48c4d42074aa68395dd516cf0d54dee2f225013131cb86c2:ZohoMail
X-Zoho-CM-AccountID: 2ee5dd3c83366259b2ba1e9826250ffebed1ef2dd213857d649ad25aba73b429
X-ZohoMailClient: External
Subject: [Buildroot] [PATCH] package/python-farama-notifications: add
 missing host-python-wheel dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Xukai Wang via buildroot <buildroot@buildroot.org>
Reply-To: Xukai Wang <kingxukai@zohomail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Xukai Wang <kingxukai@zohomail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 13b242fdaf77, host-python-setuptools no longer depends
on host-python-wheel.

However, python-farama-notifications explicitly lists wheel as a
build requirement in its pyproject.toml, causing the build to fail
when host-python-wheel is not available.

Add an explicit dependency on host-python-wheel to fix the build
failure.

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705
Fixes: https://autobuild.buildroot.org/results/536053795e3187b3f28d8872f01bc3e4ca0dc367
Fixes: https://autobuild.buildroot.org/results/926fc89baecd456158a3d28560d263d980c51d3a
Fixes: https://autobuild.buildroot.org/results/6cef7c994b369c19b87e09c3e5c21ec211e66761

Signed-off-by: Xukai Wang <kingxukai@zohomail.com>
---
 ...thon-gymnasium-bump-version-to-1.4.0.patch | 44 +++++++++++++++++++
 .../python-farama-notifications.mk            |  1 +
 2 files changed, 45 insertions(+)
 create mode 100644 outgoing/0001-package-python-gymnasium-bump-version-to-1.4.0.patch

diff --git a/outgoing/0001-package-python-gymnasium-bump-version-to-1.4.0.patch b/outgoing/0001-package-python-gymnasium-bump-version-to-1.4.0.patch
new file mode 100644
index 0000000000..66e301cb93
--- /dev/null
+++ b/outgoing/0001-package-python-gymnasium-bump-version-to-1.4.0.patch
@@ -0,0 +1,44 @@
+From bc82e3f3d0a31e939dee9a2b5edfa577ef544e24 Mon Sep 17 00:00:00 2001
+From: Xukai Wang <kingxukai@zohomail.com>
+Date: Mon, 12 Oct 2026 14:27:06 +0800
+Subject: [PATCH] package/python-gymnasium: bump version to 1.4.0
+
+https://github.com/Farama-Foundation/Gymnasium/releases/tag/v1.4.0
+
+Signed-off-by: Xukai Wang <kingxukai@zohomail.com>
+---
+ package/python-gymnasium/python-gymnasium.hash | 4 ++--
+ package/python-gymnasium/python-gymnasium.mk   | 4 ++--
+ 2 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/package/python-gymnasium/python-gymnasium.hash b/package/python-gymnasium/python-gymnasium.hash
+index 9a3b598346..03734cfe51 100644
+--- a/package/python-gymnasium/python-gymnasium.hash
++++ b/package/python-gymnasium/python-gymnasium.hash
+@@ -1,5 +1,5 @@
+ # md5, sha256 from https://pypi.org/pypi/gymnasium/json
+-md5  e401a13a7c39201ec6e55c2dac1f91f2  gymnasium-1.3.0.tar.gz
+-sha256  6939e86e835d6b71b6ba6bfd360487420876deafc79bfb7bacba83a7c446bcf3  gymnasium-1.3.0.tar.gz
++md5  39c1de8f59c47ae3a5f062ef708c159f  gymnasium-1.4.0.tar.gz
++sha256  9754f630a32abfdbb76386abe1bc1e706c982db2d62dfa119c9952eb2de7697d  gymnasium-1.4.0.tar.gz
+ # Locally computed sha256 checksums
+ sha256  7dacaa9772e856aee6943b32ef663d3634d91d72ec7bbc74d136943673f91e18  LICENSE
+diff --git a/package/python-gymnasium/python-gymnasium.mk b/package/python-gymnasium/python-gymnasium.mk
+index dd5ca59f30..dcff08ed61 100644
+--- a/package/python-gymnasium/python-gymnasium.mk
++++ b/package/python-gymnasium/python-gymnasium.mk
+@@ -4,9 +4,9 @@
+ #
+ ################################################################################
+ 
+-PYTHON_GYMNASIUM_VERSION = 1.3.0
++PYTHON_GYMNASIUM_VERSION = 1.4.0
+ PYTHON_GYMNASIUM_SOURCE = gymnasium-$(PYTHON_GYMNASIUM_VERSION).tar.gz
+-PYTHON_GYMNASIUM_SITE = https://files.pythonhosted.org/packages/4d/ff/14b6880d703dfaca204490979d3254ccd280c99550798993319902873658
++PYTHON_GYMNASIUM_SITE = https://files.pythonhosted.org/packages/fb/3a/6713c8a92c259fd7619dc93ff19e6e435463f20d3d7b180b14ce99074c10
+ PYTHON_GYMNASIUM_SETUP_TYPE = setuptools
+ PYTHON_GYMNASIUM_LICENSE = MIT
+ PYTHON_GYMNASIUM_LICENSE_FILES = LICENSE
+-- 
+2.34.1
+
diff --git a/package/python-farama-notifications/python-farama-notifications.mk b/package/python-farama-notifications/python-farama-notifications.mk
index 14759d3b1d..691f124e91 100644
--- a/package/python-farama-notifications/python-farama-notifications.mk
+++ b/package/python-farama-notifications/python-farama-notifications.mk
@@ -10,5 +10,6 @@ PYTHON_FARAMA_NOTIFICATIONS_SITE = https://files.pythonhosted.org/packages/ec/91
 PYTHON_FARAMA_NOTIFICATIONS_SETUP_TYPE = setuptools
 PYTHON_FARAMA_NOTIFICATIONS_LICENSE = MIT
 PYTHON_FARAMA_NOTIFICATIONS_LICENSE_FILES = LICENSE
+PYTHON_FARAMA_NOTIFICATIONS_DEPENDENCIES = host-python-wheel
 
 $(eval $(python-package))
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
