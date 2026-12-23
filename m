Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A2D606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 12:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j4kt1xZx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5784740B22;
	Wed, 23 Dec 2026 12:31:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0618RF-zNnrn; Wed, 23 Dec 2026 12:31:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5ED5940B05
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798029075;
	b=lNFCzy6zf1Nsm9aH3M0FU0SsZuAL28qnqx/LB4tTAld/3cSIfkTGtu3N3/vQLOvWkq9b
	 s5F9Ct969wupxK/Bqnt8odpXUrZQ5Juc0u5uulkY/dtCgYZOTsvvcg3QjJb6577LajZi/
	 K8v4oefqSv28PuTFYEMtU0wW3BhqE/G7Rbcv2+UFUf2Z1iKPiLJg0pSTCkszhOPwLGVXq
	 c2DSlJWOC+XRAqJIBhvRoi7iE/BggTseLBBrrhBE7FMLoQrkR/9TJwmQBbi1g+C34HN6z
	 KU/GurcVB+gNbGw2ZeuzeOPRuidMV1iVXDiJCU8VCEOYBS6RTBpRfRKx/QtsEFCAQcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798029075;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ITxpcz6hBfKP+XA6njM8aYudyfKzcSppeBppH7td5n0=;
	b=FDgkvqWVis5bKGScNOYH4daRkBOMbs8q6P42WZQy0hKLyVOvvMDclAao5RQVHCKwmIgJ
	 K+l4YulMMbSfHJ35auFDAkrOljvjXqhUaf7f85X+dG1u9b9vXvJ/M/htVNYx+5oTnwisS
	 1yIdhf5Q+D+7HRIJ+2LZId2OIB9p6Xwt5xtzdHq0lJt75raKKIiovC3M1tB5KXTtUpYTF
	 EP9DBT3lri0K1WfY4kJFxy7QhiSyrF8qj5uX1jXS3zHCrIdnD5g2NuHSUkK7jvdnipLPU
	 ewaZ2+tM0V6hLbZtvmXtE0e1FFCk1pIp4Y1DK4p5V3yF0/YpoIhmntQo1uXqx2bN4eQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798029075;
	bh=ITxpcz6hBfKP+XA6njM8aYudyfKzcSppeBppH7td5n0=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=j4kt1xZx2GZZ7XwR2q02oVi0cG7MYd3YUy3ztkrpG9VFfunnUMuGj30cifVEGqonu
	 Ef8NZmcXdUr14Yq9hEv8Wynriu7G/SNXsmQs3klR+gSYo4e2KHGvcMj293F7LQ4cX/
	 IRNouCmhd1TzImugpbAd6/pPB5QsrAl4TJwLxsg+GDPuVuo24pSlZGM4Zn5LImBx1I
	 SsK0fkDluiyE614eePLuj6IzMw3yp4NdUf1tg1XurCEr5GwCSsnkV+Q7ScUAK9YmJr
	 5PBowhZl2rnbFosTWVA9y6EN0GAkWq7tin2r7rC9873TUOYByv2KqSaa+leIUU+H/m
	 Vp5JIxdGCxXSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5ED5940B05;
	Wed, 23 Dec 2026 12:31:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 127A41A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:31:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 046EB80E67
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:31:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ViDZAzk8NQIV for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 12:31:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B682580F4D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B682580F4D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:31:09 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 4FC512C81F7D;
 Wed, 23 Dec 2026 13:31:07 +0100 (CET)
To: buildroot@buildroot.org
Cc: Marcus Hoffmann <bubu@bubu1.eu>
Date: Wed, 23 Dec 2026 13:31:01 +0100
Message-ID: <20261223123105.616337-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/3] support/testing: add python-dateutil
 runtime test
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Exercise dateutil's parser, relativedelta and using the system timezone db.

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 DEVELOPERS                                           |  2 ++
 .../testing/tests/package/sample_python_dateutil.py  | 11 +++++++++++
 .../testing/tests/package/test_python_dateutil.py    | 12 ++++++++++++
 3 files changed, 25 insertions(+)
 create mode 100644 support/testing/tests/package/sample_python_dateutil.py
 create mode 100644 support/testing/tests/package/test_python_dateutil.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 4dad46012e..56c67df2ea 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2385,12 +2385,14 @@ F:	package/python-jc/
 F:	package/python-varlink/
 F:	package/python-waitress/
 F:	package/python-whitenoise/
+F:	support/testing/tests/package/test_python_dateutil.py
 F:	support/testing/tests/package/test_python_django.py
 F:	support/testing/tests/package/test_python_requests.py
 F:	support/testing/tests/package/test_python_varlink.py
 F:	support/testing/tests/package/test_python_varlink/
 F:	support/testing/tests/package/test_python_waitress.py
 F:	support/testing/tests/package/test_python_whitenoise.py
+F:	support/testing/tests/package/sample_python_dateutil.py
 F:	support/testing/tests/package/sample_python_django.py
 F:	support/testing/tests/package/sample_python_requests.py
 
diff --git a/support/testing/tests/package/sample_python_dateutil.py b/support/testing/tests/package/sample_python_dateutil.py
new file mode 100644
index 0000000000..55a30edc29
--- /dev/null
+++ b/support/testing/tests/package/sample_python_dateutil.py
@@ -0,0 +1,11 @@
+from datetime import datetime
+
+from dateutil.easter import easter
+from dateutil.parser import parse
+from dateutil.relativedelta import relativedelta
+from dateutil.tz import UTC
+
+dateutil_date_time = parse("Sat Oct 11 17:13:46 UTC 2003")
+assert dateutil_date_time == datetime(2003, 10, 11, 17, 13, 46, tzinfo=UTC)
+assert dateutil_date_time + relativedelta(months=1) == datetime(2003, 11, 11, 17, 13, 46, tzinfo=UTC)
+assert easter(2027) == parse("2027-03-28").date()
diff --git a/support/testing/tests/package/test_python_dateutil.py b/support/testing/tests/package/test_python_dateutil.py
new file mode 100644
index 0000000000..ab3d73b8bc
--- /dev/null
+++ b/support/testing/tests/package/test_python_dateutil.py
@@ -0,0 +1,12 @@
+from tests.package.test_python import TestPythonPackageBase
+
+
+class TestPythonPy3Dateutil(TestPythonPackageBase):
+    __test__ = True
+    config = TestPythonPackageBase.config + \
+        """
+        BR2_PACKAGE_PYTHON3=y
+        BR2_PACKAGE_PYTHON_DATEUTIL=y
+        """
+    sample_scripts = ["tests/package/sample_python_dateutil.py"]
+    timeout = 15
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
