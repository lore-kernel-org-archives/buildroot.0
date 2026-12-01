Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3A8606A327
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 10:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P6dOT5M+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E6AF240697;
	Tue,  1 Dec 2026 10:38:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iicxhsWoKuRI; Tue,  1 Dec 2026 10:38:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ED512406A3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796121501;
	b=ggpmNvq0Cw1ylUlC6+b9PY0jwlWq3p3/8yF7a+/r/IQmf/RIeZA1Ej+GDyWeApYsLi1j
	 e3Q/WKcPY0sS6HlQNXr4cc882EJ/jBJTUoDfez+ayTf6OxuUMgJH3xKo9HSKbNxFPkwnA
	 a124Tmv1+PaIW2IaRNE8jxAlDRXyDT59yjWmJyG1cfBya8QCEFvQ8dTE0+3fhMvf3MQmu
	 JhwNVM4ZELHBiWCs9dPeANDexDk8EwyHg3pQIbsAJbED9YWXqGWyBnV1uU6GmELY0hBGv
	 tcRx0OrDGUX01m8cc4O7sdmkuKEcjK8dkLoXFb7maMrHdQsyzhYDSWk3SKL8DFv9cEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796121501;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:CC:Date:Message-ID:X-Mailer:MIME-Version:
	 X-C2ProcessedOrg:X-CrossPremisesHeadersFilteredBySendConnector:
	 X-OrganizationHeadersPreserved:X-Df-Sender:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=qYIH2bBhjZS25/ieh2+6tDTzcfy92iu2R8G83/8XBIo=;
	b=XhbXhqMzZIVA4e4dkr6awuw1FU3j2jlLE9BIXzE7pKVWzsl4nXJ1KqXIyYmqif1CEIQ8
	 RPQkORPIYWlRBjlNCkL2rmddUWhG8hnn7RJKWAxaA+wOjxHOAMiyalQ2h0ucAcWA1/sAY
	 gR0DXRGM3j5gZ6+rQesr9ShW+Kk9QrdjbH4U2aTNrFE1CayJr6rCBms3LQ5HUVYueJCxA
	 fjYoNkDX3BPGGXKavMIvdZ/yKvTrwErpBZhArbJ3ty1ZgJy25jcvoYX7TLAASeJp63HhB
	 v5wCS8A3AcnU3q5rQoj+U5WtIZH2yZ9U1QaBBKzxshwFGqsgQcTYjiNWiEMOhFxLHdg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796121501;
	bh=qYIH2bBhjZS25/ieh2+6tDTzcfy92iu2R8G83/8XBIo=;
	h=To:CC:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=P6dOT5M+Y1UI8lim6A3Yss8/nCz8nInjMSP/07V8r6jAkwtWvHMt1bBIdxv44lBzb
	 tXdGrAaVUnZIl28nK1Y+igdn0y59krReXdbhbYW9wFhmJNbgXdg4+KEkMas1NnZnNI
	 xuqUMBg5B2dIf3waLOeGwG+22E6DDwdqSSccKcKUrJNrjX9JQacH5v7CqSTYLTpSF/
	 ix28lZZF23UrusZq70T+HHRE+F4OYjKv73P6Des444fX264Cv8zupBxseHbBrfYKDG
	 wEpqJmA66hul0PonvKgVsGgY1yqoPjXyOBDGrD7WJpua+6hJl5xM3IVqv/4QMb1ThK
	 0FfJLlFDP0y3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED512406A3;
	Tue,  1 Dec 2026 10:38:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 662B0373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:38:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 57D5C406A3
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:38:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xEvk5UReHaka for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 10:38:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C740A40697
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.67.31.104;
 helo=smtprelay06.ispgateway.de; envelope-from=mf@go-sys.de;
 receiver=<UNKNOWN> 
Received: from smtprelay06.ispgateway.de (smtprelay06.ispgateway.de
 [80.67.31.104])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C740A40697
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:38:17 +0000 (UTC)
Received: from [80.128.10.197] (helo=mail.go-sys.de)
 by smtprelay06.ispgateway.de with esmtpsa (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.99.1)
 (envelope-from <mf@go-sys.de>) id 1xYLFW-000000004e7-1Ggt
 for buildroot@buildroot.org; Tue, 01 Dec 2026 11:38:14 +0100
Received: from mail.go-sys.de (192.168.1.9) by mail.go-sys.de (192.168.1.9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Tue, 1 Dec
 2026 11:38:13 +0100
Received: from go-sys.de (192.168.1.131) by mail.go-sys.de (192.168.1.9) with
 Microsoft SMTP Server id 15.1.2507.61 via Frontend Transport;
 Tue, 1 Dec 2026 11:38:13 +0100
To: <buildroot@buildroot.org>
CC: Michael Fischer <mf@go-sys.de>
Date: Tue, 1 Dec 2026 11:37:58 +0100
Message-ID: <20261201103759.175573-1-mf@go-sys.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-C2ProcessedOrg: 5fa85167-cd6f-46be-bafe-19070fe3dac3
X-CrossPremisesHeadersFilteredBySendConnector: mail.go-sys.de
X-OrganizationHeadersPreserved: mail.go-sys.de
X-Df-Sender: c21hcnRob3N0QGdvLXN5cy5kZQ==
Subject: [Buildroot] [PATCH v2 1/1] package/json-c: fix memory leak
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Fischer via buildroot <buildroot@buildroot.org>
Reply-To: Michael Fischer <mf@go-sys.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

json-c 0.19 rewrote json_object_put() to free nested objects
iteratively instead of recursively. The final release of every
non-empty object/array ended up inside an assert():

    assert(_json_object_put_maybe_free(jso, 1) == 0);

Buildroot builds json-c with CMAKE_BUILD_TYPE=Release, i.e. with
-DNDEBUG, so the expression is never evaluated and every non-empty
object or array is leaked on json_object_put().

Backport the upstream fix, which moves the call out of the assert().

Signed-off-by: Michael Fischer <mf@go-sys.de>
---
Changes v1 -> v2:
  - replace the custom fix by a backport of the upstream commit
  - reword the commit message
---
 ...ts-outside-assert-in-json_object_put.patch | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 package/json-c/0001-free-objects-outside-assert-in-json_object_put.patch

diff --git a/package/json-c/0001-free-objects-outside-assert-in-json_object_put.patch b/package/json-c/0001-free-objects-outside-assert-in-json_object_put.patch
new file mode 100644
index 0000000000..98d67595dc
--- /dev/null
+++ b/package/json-c/0001-free-objects-outside-assert-in-json_object_put.patch
@@ -0,0 +1,36 @@
+From f291fa81c6f21d925ea771a8cca597f5886309cc Mon Sep 17 00:00:00 2001
+From: Javid Khan <dxbjavid@gmail.com>
+Date: Tue, 30 Jun 2026 18:54:06 +0530
+Subject: [PATCH] free objects outside assert() in json_object_put
+
+Upstream: https://github.com/json-c/json-c/commit/f291fa81c6f21d925ea771a8cca597f5886309cc
+Signed-off-by: Michael Fischer <mf@go-sys.de>
+---
+ json_object.c | 7 ++++++-
+ 1 file changed, 6 insertions(+), 1 deletion(-)
+
+diff --git a/json_object.c b/json_object.c
+index 0a61967..bbdc888 100644
+--- a/json_object.c
++++ b/json_object.c
+@@ -435,11 +435,16 @@ int json_object_put(struct json_object *jso)
+ 		// All slots are cleared, now pop back up to the parent
+ 		{
+ 			json_object *parent = jso->_delete_parent;
++			int rc;
+ 			// jso is a child that's already been detached from its parent
+ 			// so we need to actually free it now
+ 			assert(jso->_ref_count == 0);
+ 			jso->_ref_count++;   // We're the exclusive owner of jso, non-atomic add is ok.
+-			assert(_json_object_put_maybe_free(jso, 1) == 0);
++			// Note: the call must not be inside assert(), or it gets
++			// compiled out when NDEBUG is defined and the memory leaks.
++			rc = _json_object_put_maybe_free(jso, 1);
++			assert(rc == 0);
++			(void)rc;
+ 			jso = parent;
+ 			// iteration will be reset at the top of the loop
+ 		}
+-- 
+2.53.0
+
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
