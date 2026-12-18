Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5588E606A32E
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 20:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BtR3L3ND;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/Eqj3Zm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2DD7461011;
	Fri, 18 Dec 2026 20:26:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hbgsnxBhErPo; Fri, 18 Dec 2026 20:25:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 99F1861003
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797625558;
	b=Mb0vZl96jN++hRfzFtdT+go9zXXC29I+5tPtFUy3REBYxtmkGNqIkThBLulSZnaTmKrq
	 INWVtZtG226Px0jGiwjxvoXVH9rWMquiEJN3QymNY75R8xULHe6yyRbQOCm+ZwC+diOvD
	 Ah0nFulcmW0BpMRO0C6b7SvoVild6y8f7FFFLf7srb8LY2ivMrKYTe8M8boiAai1M9Ys5
	 5f/iziFbZHxScY08QmhHCSG8k135CHhXzrZz3tAEQYF5hmk8AyODF62pXxNUYFL6scVYk
	 yJMxagSJPc3W8p3GkLrOFyhWMsmZH40/ckHFKLOj2qzaJZN93IpA3pB7cR8MWfpgJYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797625558;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8C1F3Np++8T1IDF3TW0hh2a4sChFTKjM/YZ/TDjqadU=;
	b=ob2ieoT628W5HBpzwar3+I+kWDgmPLuNiNJyBwB8gyypZpIoV/ka24878gyv9zyOJYuL
	 ZZtb1IuDunJfObuCn8eMGvSpjj7pTL88lF0OZ5QvDBtgsC1UiLf4VVYK/oJi8nq+1fyh4
	 bX6mUceTGGNw9V6VNvDSI/OB4Qt4t2VmPqS8EkbdNtwcrd8B9fNClhi7Of962qq1KQfei
	 M4Z72eklABGpegh1TxVdhkrsvAIwZz3IOozQw9//vZ/YZ8yU0eq6+nosLIId3O2ezJUFX
	 n1TH60sVo5ggHZ6CbQ9PZHChz4qFg/1FJuBmy0Rc/6tmvs5VGqejeTdHXIwt2NguzCw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h/Eqj3Zm";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797625558;
	bh=8C1F3Np++8T1IDF3TW0hh2a4sChFTKjM/YZ/TDjqadU=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BtR3L3NDr5JPUJEn5pHenGXSOFNHCi2b9S3+bhFBm8GB/WVuUEKTh+ErR7zixj8AQ
	 qHU9LvLs85h0h0Q90FB8sMQSlC2s+qRhIIMr8faPHhp7hCFJQ+FohhfpR1IFob0XKP
	 8CHLoihK0M0HCiFI5x95udPC9xnqqdA7QCVjKhMZx1LdSmkeO1WPH3SZ5yZfVWcguD
	 wzIWPkWq0lLwd6F+A43OjHuu7UpWfp6FP4YdI1XusQN/0JOL9mPobcAN8s3nr50ovi
	 QtiUrr2Jv5KAXTWPfr0mtw8lsoicsUE0wbiq7ZpJ3bT4dAVwY6qWnwVuL6e/SnxONu
	 GLOMlK8ou0BdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 99F1861003;
	Fri, 18 Dec 2026 20:25:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0995FF3
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:25:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E31CE61003
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:25:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gPBZuH9RgsXZ for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 20:25:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DE59860FAC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=h/Eqj3Zm
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DE59860FAC
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:25:54 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-86611ce2fabso1431702a34.0
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 12:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797625553; x=1798230353; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aVRky+iYm/vfnobiIhxJnU7mxQHgh1b3Q9VAt7I81aw=;
 b=h/Eqj3ZmX7zaMYjZnkKTUDGt92FW36aFomo1q7Fciw1geclOFH/tnNIh1NkgID9Iag
 FeysW6gD7wD31cyT9avVIYh14Jy2gb3jY36n0xi66UO/pco7NagvAlL4hJJDE+2vSgqu
 /bsR7buQ3k/A2LrPsTjNK0++gV4d7VD/eYhk7Cw2TUi/Ty6ARE15A89nt1GTD2B3xokX
 n6yHqAMoFterXzADKQjKGN0ocBzkTZ8BgHbs/4aDJZGaIW4pQkanlBvB6UWJr9xyrn7H
 1uCR/EshYlVrQnVWPkKm7Xd45yV/Xpf/rl4Fv4KJ5U0eCqywVstz2egGSq0OzAYu3pgj
 TGcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625553; x=1798230353;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aVRky+iYm/vfnobiIhxJnU7mxQHgh1b3Q9VAt7I81aw=;
 b=PY03RlaBA03XOcK1RryaxGpK7m6kC57TX8oopwhDVABVhlMeK/Kwz5Gx3/NOKSY0JY
 8wNltymUtp6uLPJ0zBoXyq96Rd9rSroImhzcS4739rgSPdRAUWQdaTM62Rszo/fEBIAE
 0Kqj8HyDDBQ3RZh4R640mCnUE0yxM2bXRR9PRvLNS6stBNMoH5wbPmzB/DV/WDq3+81x
 7frCHXubd71ZtdQSiGEJuscPwqmJjP6o+FGoPm16ct6gYhY2pfeybdVRJkZC007KB8B5
 HWQa6PKxidEHsGKlmaOW7sClWNKz4pMRpZwSbSuC9ehAlWRc2ovYzQYfn7HrJuJkPd+O
 VNrA==
X-Gm-Message-State: AB4q+uGF9RoI/slV8NTsX+gozhH1AmO2LCY9+KBSZAuJYokdsaRpeOpl
 1jwlTr5W9Zo4Z0GwqKR77NVWk2A73x8el4kAxFlII6jcgFxuqF3lH8I81oeMxIkWS4E=
X-Gm-Gg: AZFdTZchIyVtDEPSzowHEmOtBvB0aFGxXTNTUJq6l4+5JN8aoYDzDCt2jJQqQNbek0/
 PG0BdeVuDuV5OahmqGTJmjK1CSGuhmBLUVp5Or+d5Q0LzL6dIdn7WzlAT5VipnrsmoJXPL5uoVK
 9x3n24/M/ka5JHIBRV72M0WYmDm55Xh18i37nicZbNuP2N6dLSZSi432fQIk6gqKAPSPG1BMvak
 DZgoaY5wLFGVlQsQDIt6cPBVgpLWaU9r54N+ynXOJk4YmOykPKfIL7buD+JYDQNacBQrWc4fKdu
 6DajVsx74wVfJee8Xtt5941pcqoiz96xel03OwOGOl6AlZzbQU6bqjy8nqn0lKp2VAMnrK15wQ5
 MlhKwWi9i1UVOgEmRgxVHvSS1lqvQ5jy16LFsO490BFeQU8rNyoJJaFS7u2r4zJvJ4WV03uj06c
 kkDOeBN82PYaNsy4ueF4SEmSTegLkzkGRVUJDsqWKoi/Gaq6pbX/VTdOkAtXHKYYRCNw9uyBcgE
 JgZpWpa8ANmZzyWj2E1jlWeCZ4QiI164HpbsAt//wWjgDP8QZXXqqOZDfqZGbwKOsuOLwEsOsC+
 +vagNLtCmL+BPmjzqVOq8HcUUB2dsf7XysMnHcESD1iGW2YO7g/dR4TyrbnVVZYPwCJM1HEAD93
 0OJVE4alKY/mBO8vt657ouC3mP0zMlXHIxVZW4Pkw+TAGxWNaQ59FxIxi/n1K+M/lZLYOjkLluU
 TX7+iFT+pDn0EY6gAXPr3nlPXflQN2ZBMz6XcfPsBx0aeehDgp3EHm4CTQDO9xcfjSjVcflsS6Y
 T4rWq7xmNgLkNNxvP5KnF20
X-Received: by 2002:a05:6830:6814:b0:862:bda5:b88b with SMTP id
 46e09a7af769-866304bc943mr4781642a34.21.1797625553445; 
 Fri, 18 Dec 2026 12:25:53 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86596146f07sm12587701a34.5.2026.12.18.12.25.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:25:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Cc: Christian Stewart <christian@aperture.us>,
 James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 13:25:50 -0700
Message-ID: <20261218202550.271817-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/shellhub-agent: new package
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build the ShellHub SSH agent from the standalone source archive,
which includes the vendored Go dependencies and shared ShellHub
code needed to build it outside the server tree.

Use the systemd unit from the upstream installer with the binary
path set to /usr/bin/shellhub-agent.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/Config.in                             |  1 +
 package/shellhub-agent/Config.in              | 16 +++++++++++++++
 package/shellhub-agent/shellhub-agent.hash    |  4 ++++
 package/shellhub-agent/shellhub-agent.mk      | 20 +++++++++++++++++++
 package/shellhub-agent/shellhub-agent.service | 14 +++++++++++++
 5 files changed, 55 insertions(+)
 create mode 100644 package/shellhub-agent/Config.in
 create mode 100644 package/shellhub-agent/shellhub-agent.hash
 create mode 100644 package/shellhub-agent/shellhub-agent.mk
 create mode 100644 package/shellhub-agent/shellhub-agent.service

diff --git a/package/Config.in b/package/Config.in
index 2b3afb2d8f..d70ab92980 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -2650,6 +2650,7 @@ endif
 	source "package/ser2net/Config.in"
 	source "package/shadowsocks-libev/Config.in"
 	source "package/shairport-sync/Config.in"
+	source "package/shellhub-agent/Config.in"
 	source "package/shellinabox/Config.in"
 	source "package/smcroute/Config.in"
 	source "package/sngrep/Config.in"
diff --git a/package/shellhub-agent/Config.in b/package/shellhub-agent/Config.in
new file mode 100644
index 0000000000..e773e57b9f
--- /dev/null
+++ b/package/shellhub-agent/Config.in
@@ -0,0 +1,16 @@
+config BR2_PACKAGE_SHELLHUB_AGENT
+	bool "shellhub-agent"
+	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
+	select BR2_PACKAGE_CA_CERTIFICATES # runtime
+	select BR2_PACKAGE_HOST_GO
+	help
+	  ShellHub provides remote SSH access to devices behind NAT
+	  and firewalls through an outbound connection to a ShellHub
+	  server.
+
+	  In /etc/shellhub-agent.env, set SHELLHUB_SERVER_ADDRESS to
+	  the server URL and SHELLHUB_PRIVATE_KEY to a file path on
+	  persistent, writable storage for the generated device key.
+	  The systemd service requires this configuration file at boot.
+
+	  https://github.com/shellhub-io/shellhub
diff --git a/package/shellhub-agent/shellhub-agent.hash b/package/shellhub-agent/shellhub-agent.hash
new file mode 100644
index 0000000000..63c6f445cb
--- /dev/null
+++ b/package/shellhub-agent/shellhub-agent.hash
@@ -0,0 +1,4 @@
+# From https://github.com/shellhub-io/shellhub/releases/download/v0.33.0/checksums.txt
+sha256  1d2157dd58a55faf71a246863a1e48baa0460467aa76260b9cf373f7dd31f038  shellhub-agent-0.33.0-go2.tar.gz
+# Locally computed
+sha256  c6596eb7be8581c18be736c846fb9173b69eccf6ef94c5135893ec56bd92ba08  vendor/github.com/shellhub-io/shellhub/LICENSE.md
diff --git a/package/shellhub-agent/shellhub-agent.mk b/package/shellhub-agent/shellhub-agent.mk
new file mode 100644
index 0000000000..3e3ea67824
--- /dev/null
+++ b/package/shellhub-agent/shellhub-agent.mk
@@ -0,0 +1,20 @@
+################################################################################
+#
+# shellhub-agent
+#
+################################################################################
+
+SHELLHUB_AGENT_VERSION = 0.33.0
+# The agent source archive has the same name for every release.
+SHELLHUB_AGENT_SITE = https://github.com/shellhub-io/shellhub/releases/download/v$(SHELLHUB_AGENT_VERSION)/shellhub-agent.tar.gz?buildroot-path=filename
+SHELLHUB_AGENT_LICENSE = Apache-2.0
+SHELLHUB_AGENT_LICENSE_FILES = vendor/github.com/shellhub-io/shellhub/LICENSE.md
+SHELLHUB_AGENT_GOMOD = github.com/shellhub-io/shellhub/agent
+SHELLHUB_AGENT_LDFLAGS = -X main.AgentVersion=v$(SHELLHUB_AGENT_VERSION)
+
+define SHELLHUB_AGENT_INSTALL_INIT_SYSTEMD
+	$(INSTALL) -D -m 0644 $(SHELLHUB_AGENT_PKGDIR)/shellhub-agent.service \
+		$(TARGET_DIR)/usr/lib/systemd/system/shellhub-agent.service
+endef
+
+$(eval $(golang-package))
diff --git a/package/shellhub-agent/shellhub-agent.service b/package/shellhub-agent/shellhub-agent.service
new file mode 100644
index 0000000000..4ac5b04715
--- /dev/null
+++ b/package/shellhub-agent/shellhub-agent.service
@@ -0,0 +1,14 @@
+[Unit]
+Description=ShellHub Agent
+After=local-fs.target network-online.target time-sync.target
+Wants=network-online.target
+Requires=local-fs.target
+
+[Service]
+EnvironmentFile=/etc/shellhub-agent.env
+ExecStart=/usr/bin/shellhub-agent
+Restart=on-failure
+RestartSec=5
+
+[Install]
+WantedBy=multi-user.target
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
