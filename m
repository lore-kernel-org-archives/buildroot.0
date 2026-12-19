Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29160606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 22:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fJE30xoG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=gIjvuLRP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 64CE140B79;
	Sat, 19 Dec 2026 22:32:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 892Rnkh47c_c; Sat, 19 Dec 2026 22:32:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BC53540AFE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797719530;
	b=WdbWOEA183GZkchuQg5bPScBECqCgdfAS2ac7M+nI94Uan1tUw8YT5D5xBtJ46PEtSh/
	 2i+QEsTD/BOIil8/ZrSmwC47Aic1tVXQxCRZR0awExCtK0wEHMXvyhiYiIAuLu4x0ybfv
	 RTRTz3blddH4U2yzlElCylhSX+XOv9Ckd07QPs7RPMQbq57ivlh7MDIDzcoopGNO+ML5x
	 gP1fyXPusyqVhOQZLQAhKary9b0E7ym4NMOqJVCiU/0WpPAQd+BV+eS3RcA0GgjOYrRsd
	 IgzaAKnO7oCYVJeCO/YB+dEfnseTrdswib5NqCshEaPuSWaN4bOT3855gkJcFxQrUWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797719530;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tUED+VQf0K+WLcROILzDTd0GjD3uMpmstkxGboVchgA=;
	b=QwQLOZHRxmZHfk1LUWwHZvRi55FxtmmqOicA987wDGX3i4AcjbaylnHJmFjRTaOy4qe1
	 pzoSeAqLdPYS57QLiUb6iLAB5vP8o2MUYIl9Tof2h7u8npjVf2XR9Wor6rbkp00Pcagmt
	 mVuAE/0TXEjmE0D9bgZRgR0MSQiWZIpf0odtHPAzJ8CAH2JoWLaT3nVI8pag8p6vY48BX
	 LCTLryI047UdcShYrK3H8oFJryIOiM23q+ZORwhcjJ1vageJ/oIVnmi1BDHXo81bINDs8
	 zTjKAxylppunHjP2I+9RgERdr4niXjYshZ0DN+w+Iac6PY7VOL1V66FF4fVs4Y5NM2w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797719530;
	bh=tUED+VQf0K+WLcROILzDTd0GjD3uMpmstkxGboVchgA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=fJE30xoG5w+0DkhBmT18BYUQBa/+1fvEnRyxFbn1hLfaxbymii/izxcC2jNC8x/M8
	 5QLHx8qNB846kklqzhJubxp13diWBVdJ9yLce06QqxTeYZloW9cGPpSvJ6ngg+B97W
	 +TIElpLtpepO079wAZpAspdcbCOkL2UD8kiMQ2iTJxeuUWE55Jf1CQJN1RVsh6nS+Y
	 7RN+2lph2JpA9zUHqztyOIijx/uGhBzwa1hbceunGaLGexk/nwWAOROlNg7VM4a+nq
	 m3YWOvNlcv2JZJPhBy4zP6md2bpY4HY1bxItLDzxRFOlaQBY2CubwqmMNwQNz+Fci+
	 Aucsj+yQ9XMLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BC53540AFE;
	Sat, 19 Dec 2026 22:32:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B712111
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:32:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2967B60648
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:32:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EF216k_4i6Qg for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 22:32:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C6EA060640
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::532"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::532; helo=mail-ed1-x532.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gIjvuLRP
Received: from mail-ed1-x532.google.com (mail-ed1-x532.google.com
 [IPv6:2a00:1450:4864:20::532])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C6EA060640
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:32:06 +0000 (UTC)
Received: by mail-ed1-x532.google.com with SMTP id
 4fb4d7f45d1cf-6c7627eda34so3630853a12.0
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797719524; x=1798324324; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U8Be4mMUL2OynpOzvtPpUYC7cY/HJGNLAjsUp2Ygpmg=;
 b=gIjvuLRPY04QS5Nig2EFE64UfaBx0dTpCDCN3aFq1zK8Qxevw2SppeLrMshs7/ZCUO
 Z8lVwM5F1EbWmEX+xl01VvSfcn4vyNBJXNvX2zsDRKA6cXXuOCTkH+qTyd2YfOQ4GUyg
 XAeMtJRB2iCb/vR7TkQf/2b4IEE38Ox4Z3CBBQzk+JsYamfhcYII6ekWLN/YOvdjkNcZ
 +ZPXOVVXqj+8sxfI6F3XnPn3edFOYKuSntm8IYAe2/ydeIfOtbIaLscCFcKPco35FyQd
 ZH03YKEFS6/0QKEP1/aDPYVGxEFpD3uZu+aRjc8cqK05/6rOi1H4T9XpRlfAP+/7F3BO
 m27A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797719524; x=1798324324;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U8Be4mMUL2OynpOzvtPpUYC7cY/HJGNLAjsUp2Ygpmg=;
 b=Zmkzt533IXKsWdyBY8zUmimtvjxwUp7oYa+C6dSST8SpBK05iyVY8nZxc9DpNAyAAL
 rojwYVPiOc6B+V6lD0pAkFrXLKbA0LzUNrB4Rnt1aW82y0Jkuzf2oRyJ4xsfl24Z8AkI
 ETYFU9kJV0Qu72dSrfLCa4HuA6vkzhs/rbdAI0zrdZWPrXEsVgJ/63W0KF7z8VAiQdd9
 NnSNTNQHvun52CBnisyUj1mSUDHKNjFCytqmZX11nZpsGuai+kgV/u+fMwRVHjkUlut2
 nSXNsSbWBsDXior+qb3iv6KVaZNVIf/mxzaQucYcMQZQO6u/xz/XgFe9KLJWRG9vmvQs
 /KFw==
X-Gm-Message-State: AB4q+uETSsTP1qsDkOnt8acebTbmnM9kZFRXkXzFxWikewn4olOxFA0Z
 Jq+JrxhQGsJwOV6kv/zJtfX6+WtC9oA/nduzAg69aQiAlo2kMdVHgai9eHmVow==
X-Gm-Gg: AZFdTZds/lVzdtU99OG7TPVxgNo4onKJ/kvKBmdxYxaqN94LB0mPIyE2+405XUfUAZW
 oF53MBYOxtMqiwWiYzeRzihfFX0v5wmbhR6praeG1gbXTgmiTsmSLUnO/vwVm2InYz2eJ6FEHvf
 ReFYfP+yt3Sn8BhJD7/jnxpm/cqowLSbnQ1GKpJPcvJF7EGFfuYUpzi4IPVpnvkXpzwv7a8xF1D
 Ca0NayftmblFxvv2Jst6el8Cijl2AfyZbrFXNg3HZjCd28aWMGQPJV5VB/mO2KhN0osteR8lGOV
 CEt1Nk60NjPAAvuaxTJ9ApaJLdHc9hgc4fyTs/EyK5sTX4rjdGwI0Gpw9//lXad/SKRBk/7+RZ1
 4fTIlewicuVQdfZNwQ8VLH5D4Kom4NHLPizJbLAzh+R6IY2gI6hKAf6DHn6Cq7lRxNpQLddwV9c
 9tTGVyLOGP+clN0JSkPHiqR7+uUeSjZ/wTLc3RGnS87BgZg8y4gCZ+grtQBPftpjN2WCXL2VahC
 H+gSEynh6j8yxJzmzXp7tBSYIb2r3EjthiiKU/Oaz96KWrGq/G3H9H5F2KkkOG46ea+YMYADlfU
 qtHcVdFECrUgljQ7UL6L+3vZRHNdzzoRk3AElYkcjjBrdOewVh2yMSfv6bWpEy/61KWvoDhNdAH
 03ElrBYFepXhcacjv52aQ2f5UR2Gn/A==
X-Received: by 2002:a05:6402:c4c3:10b0:6c5:1aad:5b2 with SMTP id
 4fb4d7f45d1cf-6ce64987823mr791589a12.28.1797719524282; 
 Sat, 19 Dec 2026 14:32:04 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce4453c4acsm614394a12.19.2026.12.19.14.32.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 14:32:03 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 23:32:02 +0100
Message-Id: <20261219223202.3026791-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-tftpy: fix build without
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
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Colin Foster <colin.foster@in-advantage.com>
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

tftpy lists wheel in the build-system requirements of its
pyproject.toml, so the build fails when nothing else has installed
host-python-wheel beforehand:

  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Add a patch, submitted upstream, that drops wheel from these
requirements, as setuptools.build_meta doesn't need it. This fixes
both the target and the host variant, which are built with the host
Python interpreter.

This issue has been present since commit 13b242fdaf77
("package/python-setuptools: remove obsolete wheel dependency"), as
host-python-wheel was pulled in by host-python-setuptools until then.
That commit is not part of any release yet.

Fixes:
https://autobuild.buildroot.org/results/92f476b7d5a6054ebc62e1b35423d8052c2183c5

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 package/python-tftpy/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-tftpy/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-tftpy/0001-pyproject.toml-do-not-require-wheel.patch
new file mode 100644
index 0000000000..478ef334d1
--- /dev/null
+++ b/package/python-tftpy/0001-pyproject.toml-do-not-require-wheel.patch
@@ -0,0 +1,39 @@
+From 9d001e346c3c03a3d6a9152d2af52179020d5fa9 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Sat, 19 Dec 2026 21:17:44 +0100
+Subject: [PATCH] pyproject.toml: do not require wheel
+
+setuptools.build_meta does not need wheel to be listed in the build
+requirements: setuptools < 70.1 adds it on its own through
+get_requires_for_build_wheel(), and newer versions ship their own
+bdist_wheel. Listing it makes the build fail in environments without
+wheel, e.g. "python -m build --no-isolation" in Buildroot:
+
+  ERROR Unmet dependencies (checked against .../host/bin/python3):
+          wheel
+                  wanted: any
+                  found: not installed
+
+See also https://setuptools.pypa.io/en/latest/build_meta.html.
+
+Upstream: https://github.com/msoulier/tftpy/pull/163
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index a4a274d..213ceea 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools>=61.0", "wheel"]
++requires = ["setuptools>=61.0"]
+ build-backend = "setuptools.build_meta"
+ 
+ [tool.setuptools.packages.find]
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
