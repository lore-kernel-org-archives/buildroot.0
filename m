Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8356560A2605
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 14:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=beQiz71o
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C34B80F23;
	Mon,  7 Dec 2026 14:19:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n0MYTq_MfAoP; Mon,  7 Dec 2026 14:19:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5C68480F26
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796653195;
	b=MnvhDcmZCPrGmvRtI+1C6eoGGEpTI1lmIKShSbc01s3Z4MlkkalXIjGiEa+CRmA1IAdQ
	 VdTG11pVn0VQcyuQg0M2lDSWHHKBmkFnDtHkfNELGbTkp3XhW1okxnMNjUtDM+imRoWCR
	 hksSmkBBoCcrL5wIDC1NBKdDU5MQj1sfv5WNnLP2bBQ+4H8qnx9P12f+HW3KXBwEeMArX
	 Mk5pmcLXZD9maN9Sj8xs7b25cm9H82hSjwWtqDBEDU+NkulzEt/D4Yb7rHj2uO0J+lCSP
	 l1WlFeuRPOaWzyouKf4NCjO6b9kKDUG8eHAFUiVJP1BUIO3g4y2d++fJ8Z63oOz0PZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796653195;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=r9ZK+QvAt8A9rihbP6kM6qROsEWSkKB3dpJbe+9ohK8=;
	b=heGKk95QiYCk6BzLSps3qy+OqZ2iZqWpr4jSlMMgX9kMlsQwSCILWimCK5Ht2/mJHxvi
	 bd/wC7wWdiHTifYkreuEH0PXXnZ1q42dNrzPO+6gvhd3uh5t5tqrniRoG2as8yz5VphtI
	 SmD4GLzH5aiABw4CFPZwv8fTKQJxuCQz/9RowjljRi0BMz13Vb+GMn4uURJMwvlXzBSkG
	 PVWexAsdtoIJ7MLebgw9OlbPOuI29wB4sz0W9s7APW6+T5bceld50hvpXh+ekFp+NJXoZ
	 +QVns7vP6HZ1OrirOiTuMXedcX7WcXQMAeifmkEdD9IYRGehHNM1nqAmfEe05R8imtA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796653195;
	bh=r9ZK+QvAt8A9rihbP6kM6qROsEWSkKB3dpJbe+9ohK8=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=beQiz71oOXSqz8unXPnCMUoRNle6dneYS+yZRNS8GxTIoW1QTrV5SSvKvIKWz1CVN
	 6u2LMSsQgVkIYA0FvJlGOS0qJOElk7Ke5TMxDy8w7XW+FrBJXzbdsefsRbaojkiaBi
	 KZFaR3y3WmWB/MAckAKpdBRy7OgOOXNjfNK8ip69gXYSBHWES39lrfUpVusxdBhNxn
	 i+6GCgYYZM7G0bjsOwwi4luQ3xvYLcI3UTen6DyY4xgJgWegFEVApRgB4JQ2HtIKcP
	 DyPQShCGJweQcmIXfbn3AJeVNx3eNXq9iSL+wMUYNcfJYI/EKusZlN+Rv176Nt74Fy
	 rR+Nwtu+jP6Kw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C68480F26;
	Mon,  7 Dec 2026 14:19:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AC1BA372
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 14:19:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9DE5E4059B
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 14:19:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eIR02WxSO76l for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 14:19:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 75FC540575
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=thomas.perale@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 75FC540575
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 14:19:51 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so2014376f8f.2
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 06:19:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653189; x=1797257989;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qHFbkDlrD3GDMFL9rP0GvPATiyBq2ARU0rW7eGjVfBM=;
 b=dyKvHG53fkXX0NTZUipjRg5q8cJU76KENxKCgwFO28gcM0BMim4EDuzD+CbqQJbF3L
 iujYGTqQPzDy5qfApUk4acpTBeGn6apCcKJiUtq/ojxEC6NzuESVO1miR9gUDidr3m5k
 41HJVCs5wBX/O2TpzYVptF52w4R/g16DmaWMd2wqbeKi9puyxFGto0jx+b7zMRQw0miB
 07XxoUIpWCJwv5UMzaw0L530R77GcQpbPL5RhJFsJO487JgZv1HuKpC0mW6QlbftpZyB
 7W/9LpyJleIN2VKWD9AVREw5HZwE0quiYByEnQBpfhUpzSKkxfk+FIJ3xhQGsWxFSnTs
 jSZA==
X-Gm-Message-State: AB4q+uGWpjeYhyLkzOI4XssW1iH32Ryz6/Xo3Ju65zhXLQXaFUPuRt4m
 /nb+Jy16XDBpQl5zZncEzZpGns+FafBjXI4foJRdSCczkkj8QPrHPxSoBkrAlY+CjSyPa0vmCzj
 TltX7
X-Gm-Gg: AZFdTZe7iCdFvysL2NxO9HaoUX5uc2+NHwHIfyfqv2VXXrP07KgfzLZNuQ0WMmupNBp
 /8aujIjzAjWG/YofTrO20sm6zq20sFiy1IZc39CEwUUMdo2h4e1egFUtLEbGJHK+SfDgKgTcj5H
 m99kHsJAoFrpazNLVrFdlfNMmygLg3VacyiVn27K/C1bOdP0F73U2P8I6SCGB1jBnGf88oezBoP
 pFQZt0J3UzQPxfWeI1fvhBY+sVbpJa/0avr0GlW786xt9ge75rSilfCJ9OGq6Ae/qzxKRmBzmPx
 Eg5IVdOSX09ljhPHE1X68+Zl3HtQBrTCmXgwKY+gmRKR6j5FDgL1UnLrrgE3KJ3QgKrInUfCagn
 aOgx9hv9obwMq96J+jy8Fw2L25svr+Av3xXyvhis0HPEdPAnK3WetKKoS/I2/wFHCgnwHRuen7d
 ve7G4zDN37YUraqpb/3x7YNV3Hqpl5J+3qtPwSxa+CR1gPMy5FtHxjtMqA5OskGCyIoH9SQ1/ii
 pZxf3zV3QIWivPb4w42NokXpw74ac0EtZZRk89R6yuJdZgAN5XgM/7P1sLStiTjf8Yt6i3QnVKu
 ieEH/Z7Q6jrafz9/cLnBoA==
X-Received: by 2002:a05:6000:2c13:b0:494:bf39:21a5 with SMTP id
 ffacd0b85a97d-4d1e8611ea0mr19967375f8f.10.1796653189254; 
 Mon, 07 Dec 2026 06:19:49 -0800 (PST)
Received: from arch ([79.132.229.115]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d87sm23592265f8f.40.2026.12.07.06.19.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 06:19:49 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon,  7 Dec 2026 15:19:48 +0100
Message-ID: <20261207141948.140666-1-thomas.perale@mind.be>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x] package/python-u-msgpack: fix
 security issue
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Perale via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Perale <thomas.perale@mind.be>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For more information see
https://github.com/vsergeev/u-msgpack-python/commit/a6302d46366916601ab32178c52d9b082630995e

(alternative to commit 8cce6d6f6e475a6ec4ce8b5f48726ae8e1205391)
Signed-off-by: Thomas Perale <thomas.perale@mind.be>
---
 ...nput-and-raise-MaximumDepthException.patch | 151 ++++++++++++++++++
 1 file changed, 151 insertions(+)
 create mode 100644 package/python-u-msgpack/0001-catch-RecursionError-from-deeply-nested-input-and-raise-MaximumDepthException.patch

diff --git a/package/python-u-msgpack/0001-catch-RecursionError-from-deeply-nested-input-and-raise-MaximumDepthException.patch b/package/python-u-msgpack/0001-catch-RecursionError-from-deeply-nested-input-and-raise-MaximumDepthException.patch
new file mode 100644
index 0000000000..247f8af486
--- /dev/null
+++ b/package/python-u-msgpack/0001-catch-RecursionError-from-deeply-nested-input-and-raise-MaximumDepthException.patch
@@ -0,0 +1,151 @@
+From a6302d46366916601ab32178c52d9b082630995e Mon Sep 17 00:00:00 2001
+From: oc-8a8a9d <oc-8a8a9d@agentmail.to>
+Date: Tue, 7 Jul 2026 09:51:37 +0000
+Subject: [PATCH] catch RecursionError from deeply-nested input and raise
+ MaximumDepthException
+
+Deserializing deeply-nested MessagePack arrays or maps recurses without
+bound and raises a bare RecursionError, which is not a subclass of the
+documented umsgpack.UnpackException. Untrusted input can therefore crash
+callers that only guard against UnpackException (a denial-of-service).
+
+Catch RecursionError at the top-level unpack entry points and re-raise it
+as MaximumDepthException, a new UnpackException subclass, so all unpacking
+failures remain within the documented exception hierarchy. Document the new
+exception in the unpack/unpackb docstrings.
+
+Signed-off-by: Vanya A. Sergeev <v@sergeev.io>
+
+Modifications:
+
+* Check RuntimeError for maximum recursion depth on Python 2
+* Add MaximumDepthException to type stubs
+* Modify commit message subject line
+---
+Upstream: https://github.com/vsergeev/u-msgpack-python/commit/a6302d46366916601ab32178c52d9b082630995e
+[thomas: drop tests]
+Signed-off-by: Thomas Perale <thomas.perale@mind.be>
+---
+ umsgpack/__init__.py  | 42 ++++++++++++++++++++++++++++++++++++++----
+ umsgpack/__init__.pyi |  1 +
+ 2 files changed, 39 insertions(+), 4 deletions(-)
+
+diff --git a/umsgpack/__init__.py b/umsgpack/__init__.py
+index e7e194f..e818137 100644
+--- a/umsgpack/__init__.py
++++ b/umsgpack/__init__.py
+@@ -238,6 +238,10 @@ class DuplicateKeyException(UnpackException):
+     "Duplicate key encountered during map unpacking."
+ 
+ 
++class MaximumDepthException(UnpackException):
++    "Maximum nesting depth exceeded during unpacking."
++
++
+ # Backwards compatibility
+ KeyNotPrimitiveException = UnhashableKeyException
+ KeyDuplicateException = DuplicateKeyException
+@@ -969,13 +973,22 @@ def _unpack2(fp, **options):
+             The serialized map cannot be deserialized into a Python dictionary.
+         DuplicateKeyException(UnpackException):
+             Duplicate key encountered during map unpacking.
++        MaximumDepthException(UnpackException):
++            Maximum nesting depth exceeded while unpacking a deeply-nested
++            object (raised instead of a bare RecursionError).
+ 
+     Example:
+         >>> f = open('test.bin', 'rb')
+         >>> umsgpack.unpackb(f)
+         {u'compact': True, u'schema': 0}
+     """
+-    return _unpack(fp, options)
++    try:
++        return _unpack(fp, options) if options.get('max_depth') is None \
++            else _unpack_depth(fp, options, 0)
++    except RuntimeError as e:
++        if "maximum recursion depth" in str(e):
++            raise MaximumDepthException("maximum nesting depth exceeded")
++        raise
+ 
+ 
+ def _unpack3(fp, **options):
+@@ -1014,13 +1027,19 @@ def _unpack3(fp, **options):
+             The serialized map cannot be deserialized into a Python dictionary.
+         DuplicateKeyException(UnpackException):
+             Duplicate key encountered during map unpacking.
++        MaximumDepthException(UnpackException):
++            Maximum nesting depth exceeded while unpacking a deeply-nested
++            object (raised instead of a bare RecursionError).
+ 
+     Example:
+         >>> f = open('test.bin', 'rb')
+         >>> umsgpack.unpackb(f)
+         {'compact': True, 'schema': 0}
+     """
+-    return _unpack(fp, options)
++    try:
++        return _unpack(fp, options)
++    except RecursionError:
++        raise MaximumDepthException("maximum nesting depth exceeded")
+ 
+ 
+ # For Python 2, expects a str object
+@@ -1062,6 +1081,9 @@ def _unpackb2(s, **options):
+             The serialized map cannot be deserialized into a Python dictionary.
+         DuplicateKeyException(UnpackException):
+             Duplicate key encountered during map unpacking.
++        MaximumDepthException(UnpackException):
++            Maximum nesting depth exceeded while unpacking a deeply-nested
++            object (raised instead of a bare RecursionError).
+ 
+     Example:
+         >>> umsgpack.unpackb(b'\\x82\\xa7compact\\xc3\\xa6schema\\x00')
+@@ -1069,7 +1091,13 @@ def _unpackb2(s, **options):
+     """
+     if not isinstance(s, (str, bytearray)):
+         raise TypeError("packed data must be type 'str' or 'bytearray'")
+-    return _unpack(io.BytesIO(s), options)
++    try:
++        return _unpack(io.BytesIO(s), options) if options.get('max_depth') is None \
++            else _unpack_depth(io.BytesIO(s), options, 0)
++    except RuntimeError as e:
++        if "maximum recursion depth" in str(e):
++            raise MaximumDepthException("maximum nesting depth exceeded")
++        raise
+ 
+ 
+ # For Python 3, expects a bytes object
+@@ -1111,6 +1139,9 @@ def _unpackb3(s, **options):
+             The serialized map cannot be deserialized into a Python dictionary.
+         DuplicateKeyException(UnpackException):
+             Duplicate key encountered during map unpacking.
++        MaximumDepthException(UnpackException):
++            Maximum nesting depth exceeded while unpacking a deeply-nested
++            object (raised instead of a bare RecursionError).
+ 
+     Example:
+         >>> umsgpack.unpackb(b'\\x82\\xa7compact\\xc3\\xa6schema\\x00')
+@@ -1118,7 +1149,10 @@ def _unpackb3(s, **options):
+     """
+     if not isinstance(s, (bytes, bytearray)):
+         raise TypeError("packed data must be type 'bytes' or 'bytearray'")
+-    return _unpack(io.BytesIO(s), options)
++    try:
++        return _unpack(io.BytesIO(s), options)
++    except RecursionError:
++        raise MaximumDepthException("maximum nesting depth exceeded")
+ 
+ #############################################################################
+ # Module Initialization
+diff --git a/umsgpack/__init__.pyi b/umsgpack/__init__.pyi
+index 61a8413..9f6746f 100644
+--- a/umsgpack/__init__.pyi
++++ b/umsgpack/__init__.pyi
+@@ -35,6 +35,7 @@ class UnsupportedTimestampException(UnpackException): ...
+ class ReservedCodeException(UnpackException): ...
+ class UnhashableKeyException(UnpackException): ...
+ class DuplicateKeyException(UnpackException): ...
++class MaximumDepthException(UnpackException): ...
+ KeyNotPrimitiveException = UnhashableKeyException
+ KeyDuplicateException = DuplicateKeyException
+ 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
