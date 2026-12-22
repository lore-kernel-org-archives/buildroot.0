Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1870F606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Orm8M9yk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MjlqOp8A
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFB9940648;
	Tue, 22 Dec 2026 08:55:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4XLf8LOIXlJ5; Tue, 22 Dec 2026 08:55:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E1C9F4064F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797929704;
	b=i92DD9DV+5NDiy3iNETWPXLIQ5etd46zHHUuNMeaYxJmXzAah1ACsW4asHVWvjRmM6eZ
	 tzSN5L4YLKEICwcGgFiikfhVaTkAPOR07NWDBAoIbBNIcrsSWeKwLZne5bHbF+u8iIQ2r
	 xezAt1jwpnChku9Y779IGdeqfVhvWsdaneBG5iLuWprx2dSTMKLDxYJNLGTd4+Pj5eTnL
	 1fyUPvVIhQWdTNwpKhEgYzTrimyA+2HiJh3clnqO9OjYWqxLnXLWXKn6PeSCAgPgP70tK
	 lgUnaPNbh3bDTEXD+BQXCNAG/vDdv67bCxJkWCPGE4rsbw9dejRk8w+nOi2HCC9A0hQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797929704;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=KsUlfqbO9VFq3ztC1U9QtqX3RfIM7ze9MACarHtifOk=;
	b=e2t1WL66Icb6TQAJiPyL+NKzGKjaOGNpjDAY3sbXNWoWdUiM9fqEzXmd3Gw29QfD5se7
	 4lFCxMPEMgtkON0rDCO+XWDgzM2s4zoQuE467AIZRnKg65hrMpXtADer+MsuT1FJA6Oys
	 Ytwkk5oeib9lgRlFlsuhbWsLOrJ4kHvB1+ia6//Z3KqnZTnW9J/ZDMGXt3kAw92wKRsCj
	 EKoWBDaqxKYYLahVPB2q79OrAa/3P7SY1bmaPZ8ZaOYNDJ+/7OAEYiHkXAVBdzkZ0BNYa
	 fWN1cBF3fqw1KHK2TzP5chdIgZvKP/8gCQPpcFmk4eiNZBYHROR+6lQU/xBNDlgRPew==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MjlqOp8A;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797929704;
	bh=KsUlfqbO9VFq3ztC1U9QtqX3RfIM7ze9MACarHtifOk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Orm8M9ykvXxxeazNHtjoNUtXmTZa0IAbBLjld8ILwJl0Fkv998O5zi5VgT+lk8VSi
	 iVqDayL7Qa0ezGFUCzHsd3HIvUdjnBjefFK36OdKwxjKZPY+KpbjVKnpuMIqAjUvij
	 G6JHOCu6BSpHSoYLGyXb4LHUrgIP0Phet6NTr5Aa2+cmgp8n+1PneYnakifEl+8y4c
	 BvgbpEJDtpMFaSJTMu7m06psIBml5hg2uWO/m/oOKGOyACsLJAKrme9uokJukZ6H+c
	 WBAbyj9QWIXQBguM2zhwxsCyAnYor2WDjNBR7C82ebpLngsJzucVDMerrh+iv3glfH
	 b5hOEZxk/FJ/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E1C9F4064F;
	Tue, 22 Dec 2026 08:55:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8069C2F5
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:55:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 715204066C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:55:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WbsDxBvjDbBF for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:55:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7948140648
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=MjlqOp8A
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7948140648
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:54:59 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fve6x6nMYtleFfve6xIijB; Tue, 22 Dec 2026 09:54:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797929698; bh=VlGRwKNNV9qHr6LYJL4K4ZmK2q3JODQ6AAKi0RHRU08=;
 h=From:To:Subject:Date:MIME-Version;
 b=MjlqOp8AkdLgxRYtlt0fDoa6f8y4GpNfiF5/EHGPpbHHEqnw5jUCrPFNQxcN2be76
 jbC3jeHA3TlShMqquALIJwsZ7bZ/XcoTSW+4yA7sfx66GEtW4OU7dcwghb1AtWYzwm
 rKnf1947e7Z9zULGgGo8JneXDSWDle9L+3XuGhHNAab8e/m/MY4wqhL7RYJjX6rFrd
 OExGL8KJ2nKvT/rF39VQs3i+Pmn3AxxMWz9Vx+uy+K6XXeDVNjUR0xvCI/tgJub6M9
 h4LpiKaBS5THRKBV5jaF1gMvt68CBuT8GnmH9GQOOCgv02N/+e7jN4QTL3wy1Tvgyv
 12+AHgVXDoUxw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:54:57 +0100
Message-ID: <20261222085458.217376-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOthhki654DuC0hTL/UHgkeT8MX4sTXObXWhQPQl1LBJPMzGiacHpGORKM9devbQmwlEDeU5lQGUWwAumdpIzC+Gha2qh9hu0iMuXwL6L3zY6+zg+BHZ
 dHfSyNm06XvpLzIsu7tIstQTB5m2xPDDvKYU/5uzgBP2wM4P/EQv9EK74ihcoKt+sFygXk+5XOLS4U/i2zAPwYYgNXCxKbIEy57on0YP7A3TE8L7YMmZzpoW
 4M48hVCwrt1djpxso+AG66pKCKeFd7vZEtz/aL5Zmzi/6EnhUoal+Dzv6z4eXSJmfnJss/A60Wxxxxq0/Q9JWQ==
Subject: [Buildroot] [PATCH] package/python-daemon: fix build without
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
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

python-daemon lists wheel in the build-system requirements of its
pyproject.toml, so the build fails when nothing else has installed
host-python-wheel beforehand:

  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Add a patch that drops wheel from these requirements, as setuptools
>= 70.1 doesn't need it. It can't be submitted upstream, as the
python-daemon repository on pagure.io is a read-only archive since
pagure.io was shut down.

This issue has been present since commit 13b242fdaf77
("package/python-setuptools: remove obsolete wheel dependency"), as
host-python-wheel was pulled in by host-python-setuptools until then.
That commit is not part of any release yet.

Fixes:
https://autobuild.buildroot.org/results/85a798d64e856bb76c6350766e666b6e241fee1b

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 package/python-daemon/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-daemon/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-daemon/0001-pyproject.toml-do-not-require-wheel.patch
new file mode 100644
index 0000000000..05d938e859
--- /dev/null
+++ b/package/python-daemon/0001-pyproject.toml-do-not-require-wheel.patch
@@ -0,0 +1,45 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Mon, 21 Dec 2026 01:05:39 +0100
+Subject: [PATCH] pyproject.toml: do not require wheel
+
+setuptools >= 70.1 builds wheels without the wheel package, so listing
+wheel in the build-system requirements is not needed.
+
+With it, PEP 517 builds without build isolation, as done by
+distributions and embedded build systems like Buildroot, fail unless
+wheel happens to be installed:
+
+  ERROR Unmet dependencies (checked against .../host/bin/python3):
+          wheel
+                  wanted: any
+                  found: not installed
+
+Also raise the minimum setuptools version to 70.1 accordingly.
+
+Upstream: N/A, upstream repository on pagure.io is a read-only archive since pagure.io was shut down
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pyproject.toml | 6 +-----
+ 1 file changed, 1 insertion(+), 5 deletions(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 63693d0..1ef855e 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -151,13 +151,9 @@ devel = [
+ # Minimum requirements for the build system.
+ requires = [
+ 
+-    # Reference implementation of Python wheel packaging standard (PEP 427).
+-    # Documentation: <URL:https://wheel.readthedocs.io/>.
+-    "wheel",
+-
+     # Framework for working with Python packages.
+     # Documentation: <URL:https://setuptools.pypa.io/>.
+-    "setuptools >= 62.4.0",
++    "setuptools >= 70.1",
+ 
+     # Python Documentation Utilities.
+     # Documentation: <URL:https://docutils.sourceforge.io/docs/>.
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
