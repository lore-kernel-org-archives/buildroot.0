Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813CA606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 10:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sgpBxFwM;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=QesPVlfr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 49F4981FA5;
	Sat,  5 Dec 2026 10:46:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id blBMyCdhO6Bu; Sat,  5 Dec 2026 10:46:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7320781FA0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796467615;
	b=F4q5B3fdul/Ef8IEJGVMlVkZ4SgGVYSoV5s+fEq7XNZA5vW5EvCSVwqentoRWNFQBEfp
	 C09Koye7JjH/kNmmxCtjd0g/m8KElj3tFwD6/eJ8EcCkMmdqn56OpLSXFy8NCxpmeoSBC
	 U3+GsowP0ao5fchjCCeO9Z9dr8N9NX098OOlH+kbXfJkYq+4ITXHu1SM64SM4Ef7KqtA3
	 HSmy+EIGqcX4QrtLg0A9s8OXF42Hkxrjb4/QZyJOPx9p8LxuzIcq6wOwc+bbbIg/6EHUJ
	 qxShE4ayrP5wqET6rh673IoOC6UvrGwvdUfGT9Ajutst8Wkn17EoOUZK5ceiLQNwhSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796467615;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-MIME-Autoconverted:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=R9k3xM9M2zUvdc4Ob9cLQJA3pK4J+X0Ql7kq0j6hBNk=;
	b=Y0dnxu5Fo/C1XFeOoLkgjdrff2gVWaYhFO8vclWJXPqRbsFgxNxN0aGjBC9+zxKmcO+f
	 SHcx/KtOQbkHPSBJDJ8ex3mHPjHvxY7AfRh9X/XENwht8kix0zvG3027Fbnx9l79ZcxSy
	 flIhEB/qgrkyjF43L6t9iEJ0sE97vY2br5VJbVBo0O9CDeM5e0t3LKjRm940easiBzmPO
	 Wiva3rkUqvbHRguTSvFX00FX2fcWskCB1o08dHu+LBz+cjZPN+DFTxz2kp6JpaWQT8oUJ
	 +UYSugU2VH7jc0FHBGJ4djm0+czPy+i4pO3hoKd5A5OiQUj2Dc5QFc9hLrI1Dg7Qhlw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=QesPVlfr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796467615;
	bh=R9k3xM9M2zUvdc4Ob9cLQJA3pK4J+X0Ql7kq0j6hBNk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=sgpBxFwMyL3meRIOny4sdFLPg8R40FH6ogLSkMqcmpoBv5LK0bAiCMfFjZ8Yzjo/S
	 65K7GTDhXgEGH8LMDrJ+OMb/GOPZJa77XxmejR4ksdhvf7x7+XwRRJRU1vmm1BU5I9
	 vq+40DlXZ3NL7saosvdxUWJ1I4IPk41CZ+ZRHd39Rvj6uSy1y/3HX8U/x6gvN9DISu
	 V/br6O65zHE2hUJlc9OQb06NsFB4yKEPDZ5CJyfAE7q94ygNv9S9VYh7YtZ4c9v7eB
	 HgI37oHOvFenM6Ns7CCh7U+DxiMBw5lN5Wdh8i9QHfrrMqpEJJiPz47vXhFe4o628I
	 qaBOE3CG43oZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7320781FA0;
	Sat,  5 Dec 2026 10:46:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DDAB2C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:46:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2F2F881FA0
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:46:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UkMKWL2ZE8lJ for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 10:46:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C212C81F4C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peko@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=QesPVlfr
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C212C81F4C
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:46:51 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=QesPVlfrbeLCSyspiPZLdfhso6z1fFQXH/kYwV1mNWRgoziDpU5/+ash+oH+MrkgPID8YWgO5LZUrJhhNbY91UGSrlTQJCyS95TW/JxlgHSkktwa4Y4R3FrlOjIoJZ2nlGqzx++R2MI/SpUF6r5SvQM6P+xYXqhco05cxd+c+YivHUtgsWBTQyxgjUnBuuTpKhBWwaNsRrYa31uwRKrJzDS0mfaYrbdTukjs8eJj6AF4hhv72ZcczpPzuy6+IsKyv83knemu2ioSWXpI+JDK/nSQp/kSp2FtnJG2VxovR9q/TD0azmtyevtAcT823e/s2UBOtqoDMpDKE1JyKb2Ejw==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=5eSk2X2wtJITanxMJxyBzOgi2/XuYjaeAWdpXQHQxZ4=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -2013938006; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 05 Dec 2026 10:46:48 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peko@dell.be.48ers.dk>) id 1xZnHz-0000000BaKQ-0Dun;
 Sat, 05 Dec 2026 11:46:47 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: buildroot@buildroot.org
Date: Sat,  5 Dec 2026 11:46:44 +0100
Message-ID: <20261205104646.2761238-1-peter@korsgaard.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Subject: [Buildroot] [PATCH] package/haproxy: bump version to 3.4.9
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Fabrice Fontaine <fontaine.fabrice@gmail.com>,
 Thomas Perale <thomas.perale@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bugfix release:
https://www.mail-archive.com/haproxy@formilux.org/msg47832.html

Signed-off-by: Peter Korsgaard <peter@korsgaard.com>
---
 package/haproxy/haproxy.hash | 4 ++--
 package/haproxy/haproxy.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/haproxy/haproxy.hash b/package/haproxy/haproxy.hash
index fd0c4ce4d3..93632ef648 100644
--- a/package/haproxy/haproxy.hash
+++ b/package/haproxy/haproxy.hash
@@ -1,5 +1,5 @@
-# From: http://www.haproxy.org/download/3.4/src/haproxy-3.4.8.tar.gz.sha256
-sha256  024bd521a6cbbe32b426853147e6bbd6a89b107c5a34144846193fee5b7c6ed1  haproxy-3.4.8.tar.gz
+# From: http://www.haproxy.org/download/3.4/src/haproxy-3.4.9.tar.gz.sha256
+sha256  896c55b6029ec2a841617e92a327a335f36a8968e7d51a47eada159673c2f320  haproxy-3.4.9.tar.gz
 # Locally computed:
 sha256  0717ca51fceaa25ac9e5ccc62e0c727dcf27796057201fb5fded56a25ff6ca28  LICENSE
 sha256  5df07007198989c622f5d41de8d703e7bef3d0e79d62e24332ee739a452af62a  doc/lgpl.txt
diff --git a/package/haproxy/haproxy.mk b/package/haproxy/haproxy.mk
index fa24515740..b572a775c9 100644
--- a/package/haproxy/haproxy.mk
+++ b/package/haproxy/haproxy.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 HAPROXY_VERSION_MAJOR = 3.4
-HAPROXY_VERSION = $(HAPROXY_VERSION_MAJOR).8
+HAPROXY_VERSION = $(HAPROXY_VERSION_MAJOR).9
 HAPROXY_SITE = http://www.haproxy.org/download/$(HAPROXY_VERSION_MAJOR)/src
 HAPROXY_LICENSE = GPL-2.0+ and LGPL-2.1+ with exceptions
 HAPROXY_LICENSE_FILES = LICENSE doc/lgpl.txt doc/gpl.txt
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
