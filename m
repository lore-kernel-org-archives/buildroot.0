Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA107606A69D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 20:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ek3qzVNy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5lbzfnU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE44381F23;
	Wed, 16 Dec 2026 20:12:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qvCWqcMBFSkn; Wed, 16 Dec 2026 20:12:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B889981F28
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797451955;
	b=X2cIrp+ctpI1Yg5hlh8vMCg7BbcuNExuPNGvkUqoCLNXLJXivdFLgcTl80MEn9f31oiz
	 1xnHGFMXf8R/rlLZ48CWuDZl7ZF4RLUWk9Y6KXF9Ytr3Il61Zdaxd/qCjmXMsCAgYy+o9
	 38bqwxe+AzgAvT5g6+4SdsTSMnSkBGMQrtffbmzgSzNyU9dujYqGdJ3IQGJ2VCBDCdBGd
	 DlR8excgCBlXQIO9DLFcP+CyKi7Aet9pseUEAGI5y1/FmClVDcli3UEaJgjFQSOnhoTzU
	 YAllwQZXNoAn0+WcfqI+WHc4D6EoXzkixwDNQ3zD5ny94sKTMhLBffAxGimpCAFPawg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797451955;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=cbjk7kjPsq5bC1g8itJI9mv2yMuZ8PAl4la7H8NW4nw=;
	b=WeEF0B3Z5aZiMMOKvCosIyZeQQ6xoH5d1kIzyKOOKSjL73esylLuK+rUM0UpkwdCcZRB
	 RxhGQsd6ELPvRN4TkMeGtAC9CrlVAgXdoJFXbhHCZA/BmYPWIgN5Gcnf8c1HbEMJ5rFmu
	 gzEM9dxbBST+1HZl4Wr/2EpyOPrfk3qXXK4kNZYgVssSIJ6XTdlLZ4VxjqcDRjAHulpJp
	 ISQRoD0EcIrr6pY8qxVDKzUmRFebMiN2se38ufLrEemIYakX2zUsBxMPgjHxHWPgusId+
	 XG1cRSQhRHXEFngBP0w3JcGCrtzaJKU3aLa737SBREXp2VoZ7A40tZiSk9MX6KxwU6A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797451955;
	bh=cbjk7kjPsq5bC1g8itJI9mv2yMuZ8PAl4la7H8NW4nw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ek3qzVNyvUpYV65okw5VU9lrley94EI/j1EYf8lnHewmwFBtzYT7ltztOfhphLGcF
	 5v1n3TXbNWsJxGzNEo0HcwaI3eEwPSGup1GaHTlpHNZsBeTokJDSbXvRcqo7ZC6vDn
	 E5atgFSYktD4H0Bw2tbTNKsDhI4Cw7aXwzFZDK0SlVWVj2OCVGwo/iKOeiaeDyaek6
	 tExC8IPOXpqTjugrBWsFNq2uOhzH9IepRvuxshFc+e+zFnNJSF/efcswiTO5efIxzM
	 4gyOrw0PiIiLCSbvWKcG2ZUX/GmT0vVFTBlrRbaM3GDUjAHTkifFWPj5lmx1if5AP/
	 9FyzCclzQranQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B889981F28;
	Wed, 16 Dec 2026 20:12:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BC1DE762
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:12:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A2C5840CDB
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:12:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CNCkzQv4cbjF for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 20:12:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E142640CE4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=K5lbzfnU
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E142640CE4
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:12:29 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-6d290b10a35so18250eaf.2
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 12:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797451948; x=1798056748; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KwjL0itX3ZzQiVsbhQ6Vh8BugK5uXO1LrIc7k4gUcz8=;
 b=K5lbzfnUoTZYcfFVJBZ4SKCkUYTarV9PD8EVnPqTxVIlrkq4A+WTsnpLUrdujxVipV
 jh3l8Sf95w3O0C9FS0idmUWv+kS1nJsHu/Ix0mhUtN3U3hh/dfcCYByjgOnxKqZOAvAd
 U5JFs9qKl+pArnezI5lqUy5m2Vieh3PTp2o7+mspqhZ544Fhe6Z0bTN2PyHHQKMcoRY/
 0MkvY7iz6wnBmY5lBkOh5P/t1ulqWxrjgDgmkgjZz8z7B6wGG3oQtL/XWDedQsJmm1Up
 Ikkwwe3Cll2JqWreTM+1Pib0/XkDsz6acp1h/l/SZkaBQbJYJWrjHF1DlLygYWlgXjhk
 yvrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797451948; x=1798056748;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KwjL0itX3ZzQiVsbhQ6Vh8BugK5uXO1LrIc7k4gUcz8=;
 b=L507f36lPo+oEMQGbxlR1RRvAG5zdIxGJ4Stf/X5cCuX/CbtTZwUmPvfqqpH0TZmTj
 Pb8dyUxjWnrZVVa12lxIN/lxebCTzlQx89aR/Jslb4pqPrkEmlBdEQPstvW2J1zRSQam
 BoTG/weVuxb4G1kzqWAQV5FzxjvxA+ng+ka/3XjvsW8RMEmPf8AXi6XcPdjgJpxTUEMu
 2rYt/HtBIIO/cHZKxxFsvfxZcUqw7McX3LZnJDOMKUydUHF7izaclijAOxNUvnm31WQz
 6/8njk+vG10KRq6m5hikmFSf43Yp8zuT7lZTcQZBdjH+GBpls06aLhbzLy3E2LKOFp49
 RxAA==
X-Gm-Message-State: AB4q+uE/VJomb3tJ67Ytp2qmg4kk9ldXSeKyla9+/cOX707dMW83tQsk
 CRZQ7S5yGfZ+h6V5timH4lWW6V9LrvtFnr1C4NUjSnc2k00N/fBP1bbnNqFroWxhc/U=
X-Gm-Gg: AZFdTZcsBqBwWS7DJXj8n2fk8fq69Wn+UURkl5cQ4GLsCz+DaWZfRk5Q3cL0JZKWy0Y
 TrRZxK6Y2DNXLZ8EdivxuMrT+KWCQsdPPK969wKfGU2WVB6vj4l8UraRdLs6YAE7Z7qIjwgfbXh
 H8B5kONSU+FI9vV+MiD5DsmbKKillABnMozQKNrPQn82sXMul/uiuByI7il7EvVXX9sLmhy839g
 /KH2SA8CyK0nAeLvkzagRpQdBcO/img4B8UR1jnUTwRsnMyu2fQg8xJPVeWlIoPVJIqAxxvt/6u
 5j+g2zFtJO4nMx7GMS2hw1nuAg2GsCsd7Joz9GYD+kKja30BrWfssV7KlklcoDfVHBcMtBlkFmi
 q66Mt3OjsGCpFLk78wtSjTHIB6sE+68DC+s4bb77J/CciZ7IEtWjnKwSGHJYSLH+9zFt4LVQudh
 Sm0vko2COILzgRuYz+ujF8DgEl3l8QdrxyWNhLgo0wdliY7XPbg3hZA8Oa/Q8DqHH1LLqHnNvlN
 9DgmYs9uCyBYVPklLKyAWT8ZsKIdfRXLzfeFpcCkRvb4Nb3cD0PPcH9lsOOKC6eU7fojz3RfMd5
 JCjgkkwL6sv1Vi+C4JW9YA2hinhpBSozegSRhHPUpqVuK3tEIfTnrbYvYL3yX2DB4C307JJyHP0
 VAtacisJQ38TzdzGqBqhZ5Z4Hs78lX/isVQqRlyr9cIlGoLEwjULdSxglJ6JH//9CozUUmevG9Y
 X/VSQIGbNI97lFtjYTSMjIJ5hN9QWnufG2wEfHbLHx8lAjJXD0s7Wemt+6TN4mwDNgHDNKuvc8N
 Z77cbR0HsHTdaZ18Ns7ZZOcQQ==
X-Received: by 2002:a05:6820:6aea:b0:71a:eef9:f9ce with SMTP id
 006d021491bc7-71fe49e3ec7mr2793551eaf.8.1797451948567; 
 Wed, 16 Dec 2026 12:12:28 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa146602sm6066100eaf.1.2026.12.16.12.12.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:12:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 13:11:25 -0700
Message-ID: <20261216201125.2896368-4-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216201125.2896368-1-james.hilliard1@gmail.com>
References: <20261216201125.2896368-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 4/4] support/testing: add python-mcp runtime test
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
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that the mcp command reports its version, then register a tool
on an MCP server, call it from a client and check the structured
result. Use the SDK's in-memory transport so the test does not need
a listening socket or an external service.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 .../tests/package/sample_python_mcp.py        | 21 +++++++++++++
 .../testing/tests/package/test_python_mcp.py  | 30 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 support/testing/tests/package/sample_python_mcp.py
 create mode 100644 support/testing/tests/package/test_python_mcp.py

diff --git a/support/testing/tests/package/sample_python_mcp.py b/support/testing/tests/package/sample_python_mcp.py
new file mode 100644
index 0000000000..3516bf5fd3
--- /dev/null
+++ b/support/testing/tests/package/sample_python_mcp.py
@@ -0,0 +1,21 @@
+import asyncio
+
+from mcp import Client
+from mcp.server import MCPServer
+
+
+server = MCPServer("Buildroot")
+
+
+@server.tool()
+def add(a: int, b: int) -> int:
+    return a + b
+
+
+async def main():
+    async with Client(server) as client:
+        result = await client.call_tool("add", {"a": 2, "b": 3})
+        assert result.structured_content == {"result": 5}
+
+
+asyncio.run(main())
diff --git a/support/testing/tests/package/test_python_mcp.py b/support/testing/tests/package/test_python_mcp.py
new file mode 100644
index 0000000000..a49129e3b0
--- /dev/null
+++ b/support/testing/tests/package/test_python_mcp.py
@@ -0,0 +1,30 @@
+import os
+
+from tests.package.test_python import TestPythonPackageBase
+
+
+class TestPythonPy3Mcp(TestPythonPackageBase):
+    __test__ = True
+    config = """
+        BR2_arm=y
+        BR2_cortex_a9=y
+        BR2_ARM_ENABLE_NEON=y
+        BR2_ARM_ENABLE_VFP=y
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_PACKAGE_PYTHON3=y
+        BR2_PACKAGE_PYTHON_MCP=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+    sample_scripts = ["tests/package/sample_python_mcp.py"]
+    timeout = 60
+
+    def login(self):
+        cpio_file = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv7", kernel="builtin",
+                           options=["-initrd", cpio_file])
+        self.emulator.login()
+
+    def run_sample_scripts(self):
+        self.assertRunOk("mcp version", timeout=self.timeout)
+        super().run_sample_scripts()
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
