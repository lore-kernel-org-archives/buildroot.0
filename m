Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAF1606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 17:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=R5DMiZjb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4RtsH1E
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E138480C66;
	Fri,  1 Jan 2027 17:59:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id axzE6sv-0epX; Fri,  1 Jan 2027 17:59:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8C09580C68
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826349;
	b=OGJnCHa8IYq8hWEtIygSriJYBE+fHV6mklJ7o9rx1lQI0jqzOmuidxfQtS5ffrEUrUNq
	 u2fF4GGxNXPm1flpgtppe0JsX3TsrHuy+J2FFy7qjMv0OMlB/ke1v3WmRmWGt3KdQorZx
	 N+QAzvAsJ6FFxvAptP2MPhsTMz6Eftdif1xucijCUNRR0csvJSgvbY6ubGSmk5d60ENWl
	 R6VIwmc8xB9cTiJ2BFio+r9yJJXXHjgB96lk3kQz+cFTbzpftrEiHhnG2bikfh276p9MA
	 zX7qkAH96Ujy1TEyb5JFgeCLaJef4SmCbBbVK1OvNDRN7jDLIoSKuQiz3Ztm8hQ4d6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826349;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=NCEECGWTM0ykwFymGX4nYOq2niZVB1XekN5id+Y1F/g=;
	b=UAZ7piXoB3AGRkypPYUOCY5tLQkiqu+2Mzc/qzFpkKz5hzVvcemqspMX5F2WLD93C1Ig
	 cPXCzBx0Pi9ekoIPUZLWH10sdhghmcU4jYQDSKbNfakTdVgrs3t/eUQJyNTYdOoj+Bt1l
	 aii3zMjG69JS3EU43qDdmU/4D4RVQKebb3y60aIGDJXBWn1ML2I5c68LSdNAs7kkktO9Q
	 fAOHrh31gVKY1aGYdjzYoRDphpr0KzfCf3MHVmwDvy9J+GgISl2qAS9Kz9PxAbdabbNdy
	 mtK7mLadwcOQ5z/HOU3Ikb/JCYTfG5mzMLlDwRVTvL5n0zP1+1+7cnST4V2w/cWa54w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4RtsH1E;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826349;
	bh=NCEECGWTM0ykwFymGX4nYOq2niZVB1XekN5id+Y1F/g=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=R5DMiZjbglap29nda2IEUhGN+8E/W7vRJuZoVptq6sjU05q8h7OcVt3v5vOJHQqaU
	 y6sWvjQAcU0dIWyY18ZU4BRaYSpD7nEBrYf23qD5UgV2AKK4O7/SG4qVluu0SoJIVH
	 g58Dhn3ui3dSkMCSlJZMqPqHHYYfd4OmEsAua25ujOcTMunmrLANh4snyzUUu3qW2b
	 W2e1KAglMldUW4Wf5U83KCjmo3S7mQpNyKIsT3Rm+IpqY6YWpuF5YN8FmrB7tW0ryR
	 p4GRhL3VVnYJLbY2AQYnpc+dmKVt0YtslJn//Up1qarHqWWK9QsEO8eNxwPb8848nm
	 eLunL/YcWAFnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C09580C68;
	Fri,  1 Jan 2027 17:59:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B4A6BD7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:59:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9FFCB80C66
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:59:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DV7T9UHbSJ68 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 17:59:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2E90980C76
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=X4RtsH1E
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2E90980C76
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:59:03 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4f1579078b9so5329760f8f.1
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 09:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826341; x=1799431141; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=434JPu7ZHRg3pVJM8cbGE2ZzC9V0Bdh9rNU8TSeWqoA=;
 b=X4RtsH1EoZ5giTdDXC2J4bGDwgAJ18URF1IBFeueu0SlCDerQaIO3fGuKuuwuhRAdD
 XjEV3zIsgKrc4+cgdnsEpuIlvJlhoNKUFAR//XN7B26y7V97znushUJ9Y7N7jpAAxEcq
 brWVNzWnKEJdlKvN48xn5ZmFuGaDe51AkUf68ietu5dTDuKDzO+SKu+7uMnfL15Vob7b
 tndteV23jaUm4ArcGhN8VM1g4TJEnKlK//gFabw2fxQ0fEV08hjtBC6H+IkraDd+yfq6
 yzZFpigOEvvYimWBPXOGZcBVIRzaQEMnmCqRhemW7fpCDIoGnUL9ZLRcBME7E9HO79+K
 MgqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826341; x=1799431141;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=434JPu7ZHRg3pVJM8cbGE2ZzC9V0Bdh9rNU8TSeWqoA=;
 b=hyAE4VCA6/EbCUI1Qv9y/NgFclWFSVTybmv5X9T8VoEKAxM49EBaxVxjBUEC3VTRYm
 ZNOfdOnN4wttWUf0gn8JAdqfIg9YDRC3EnXqIhQNEs+W+6IgBdCpi3s0QhWbNqVgcvF+
 xhnpGFylOyid1Tokt4CetkgwgpXI2pX7iYgiA3RFQNhz4IME6wgX9Ad/VV3ssRc6xWO7
 xwdJvArYEac85YJ9Q1m3wlHdLn18UmWBLlPa0AJLsXk6gJVsf4FOCgQIuFvVGZgW/+1V
 83ZQsu9rsVDNXgApDguqA1PQ7ZW0fPqIbGmTu9yZyEahfee/GAUhb5+JCqp15HHrf32p
 gmXA==
X-Gm-Message-State: AB4q+uFy6089zYOBSdBXnKUTRGwSrr7cyQdHhWSaXyKF3V7y7suuLU8d
 vZPvvkuv2RW7IHEihuMCEMJG36W8cOFOP7nc+tFmRl8MdHpV3CrXjasA74yW/g==
X-Gm-Gg: AZFdTZeldQFnU+zjKO/23ve7daWtxRX4Ijj4pSTEMpRuQx3XaXZn9y8mgs0LVrqxYsc
 AvZ5y8L+oRPRvfcbwWs+yH2nkVvCMe3TCC1B0WVM0QteEvYjqrIa9zZyTg438UdfuAQwIkpjg/h
 yFaw45x6J2Du9HSKfuNd9Jygw5DECpk26G5NadTp0rMn0ijm04NViU8QaVg5Rikcyd4Fo1j+Vuq
 4T/IH0RTp4o2/tXGA2roMQj4VyRLmvONNF4rWs9Tkshi/pfsfPBoZHp0qpqjyxvM2U2rclAVnYR
 H5tS8udGDhNjqKx9BMvFpNWVPDEjCb64Y9t/fNoHD1k8mvUKENPlRbTwcjtfx0RswuA/DMzLNit
 hp0Z8looT9OVvjfqMKVb0uYJ4FMkE45SrZ3yJcPF/d6PLw3DABSxzlN5T8sQndr2IMYi9sFkOyO
 RG/9JHhoxwTXd/s6Qs75Lo8f1m/TuP8udxH/klh77X+/W7D1Sd4To0zXnq37W5hbi/0gtCALm+V
 ehyP0/Czy0kQUqjJ7Q4c0+27mLsReLEaOlSAE7G5bMCayCCOZ4r7jItwYKWixVDrDmIJOnUmGCj
 V1ERgGM+dfnhofGz5jgVoYjjzuj38r9FSDEMnKIwNcMReATtFGvjTqP2ECliMbo6SBoaHeIu
X-Received: by 2002:a05:6000:41d1:b0:4ec:3253:79c3 with SMTP id
 ffacd0b85a97d-4f00e1d868emr50574358f8f.52.1798826341250; 
 Fri, 01 Jan 2027 09:59:01 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ea99db3sm60557272f8f.45.2027.01.01.09.59.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 09:59:00 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 18:58:47 +0100
Message-ID: <20270101175848.3860286-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101175848.3860286-1-angelo.compagnucci@gmail.com>
References: <20261119095629.1990220-1-angelo.compagnucci@gmail.com>
 <20270101175848.3860286-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 6/6] support/testing: add python-web2py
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
Cc: James Hilliard <james.hilliard1@gmail.com>, Julien Olivain <ju.o@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	NUMERIC_HTTP_ADDR,SPF_HELO_PASS,USER_AGENT_GIT,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The test boots a system where S51web2py starts web2py, then logs in to
the admin application with a script, and opens its site page with the
session cookie:

- with a wrong password, the login must fail;
- with the password set in the configuration, the login must redirect to
  the site page, and the site page must open.

This checks the admin password generated at build time.

Then it checks the init script: a second start must find the running
server, and nothing must answer once the service is stopped.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
  - log in with http.client and check the first answer, then open the
    site page with the session cookie [Giulio Benetti]

Changes v2 -> v3:
  - new patch

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261119095629.1990220-6-angelo.compagnucci@gmail.com/

 DEVELOPERS                                    |  2 +
 .../tests/package/sample_python_web2py.py     | 27 ++++++++
 .../tests/package/test_python_web2py.py       | 64 +++++++++++++++++++
 3 files changed, 93 insertions(+)
 create mode 100644 support/testing/tests/package/sample_python_web2py.py
 create mode 100644 support/testing/tests/package/test_python_web2py.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 10d2de6dc8..a4485a01bf 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -282,8 +282,10 @@ F:	support/misc/Vagrantfile
 F:	support/testing/tests/package/sample_python_matplotlib.py
 F:	support/testing/tests/package/sample_python_matplotlib_qt6.py
 F:	support/testing/tests/package/sample_python_pyside6.py
+F:	support/testing/tests/package/sample_python_web2py.py
 F:	support/testing/tests/package/test_python_matplotlib.py
 F:	support/testing/tests/package/test_python_pyside6.py
+F:	support/testing/tests/package/test_python_web2py.py
 F:	support/testing/tests/package/test_qt6.py
 F:	support/testing/tests/package/test_qt6/
 
diff --git a/support/testing/tests/package/sample_python_web2py.py b/support/testing/tests/package/sample_python_web2py.py
new file mode 100644
index 0000000000..801c7d2467
--- /dev/null
+++ b/support/testing/tests/package/sample_python_web2py.py
@@ -0,0 +1,27 @@
+import http.client
+import sys
+import urllib.parse
+
+
+def request(method, path, body=None, headers={}):
+    conn = http.client.HTTPConnection("127.0.0.1", 8000, timeout=60)
+    conn.request(method, path, body, headers)
+    response = conn.getresponse()
+    response.read()
+    conn.close()
+    return response
+
+
+# Log in to the admin application. http.client does not follow the
+# redirections.
+response = request("POST", "/admin/default/index",
+                   urllib.parse.urlencode({"password": sys.argv[1]}),
+                   {"Content-Type": "application/x-www-form-urlencoded"})
+print("login:", response.status, response.getheader("Location"))
+
+# Open the site page with the cookies of the login.
+cookies = [cookie.split(";")[0]
+           for cookie in response.headers.get_all("Set-Cookie", [])]
+response = request("GET", "/admin/default/site",
+                   headers={"Cookie": "; ".join(cookies)})
+print("site:", response.status)
diff --git a/support/testing/tests/package/test_python_web2py.py b/support/testing/tests/package/test_python_web2py.py
new file mode 100644
index 0000000000..0e65c12caf
--- /dev/null
+++ b/support/testing/tests/package/test_python_web2py.py
@@ -0,0 +1,64 @@
+import os
+import time
+
+from tests.package.test_python import TestPythonPackageBase
+
+
+class TestPythonPy3Web2py(TestPythonPackageBase):
+    __test__ = True
+    config = TestPythonPackageBase.config + \
+        """
+        BR2_PACKAGE_PYTHON3=y
+        BR2_PACKAGE_PYTHON_WEB2PY=y
+        BR2_PACKAGE_PYTHON_WEB2PY_PASSWORD="buildroot"
+        BR2_TARGET_ROOTFS_EXT2=y
+        BR2_TARGET_ROOTFS_EXT2_SIZE="200M"
+        """
+    sample_scripts = ["tests/package/sample_python_web2py.py"]
+    timeout = 120
+
+    # The root filesystem is too big for an initramfs
+    def login(self):
+        ext2_file = os.path.join(self.builddir, "images", "rootfs.ext2")
+        self.emulator.boot(arch="armv5",
+                           kernel="builtin",
+                           options=["-drive", "file=%s,if=scsi,format=raw" % ext2_file],
+                           kernel_cmdline=["rootwait", "root=/dev/sda"])
+        self.emulator.login()
+
+    def login_admin(self, password):
+        cmd = self.interpreter + " sample_python_web2py.py " + password
+        output, exit_code = self.emulator.run(cmd, timeout=self.timeout)
+        self.assertEqual(exit_code, 0)
+        return output
+
+    def test_run(self):
+        self.login()
+
+        # S51web2py starts web2py at boot: wait for it to answer.
+        for attempt in range(60):
+            cmd = "wget -q -O /dev/null http://127.0.0.1:8000/admin/default/index"
+            _, exit_code = self.emulator.run(cmd, timeout=self.timeout)
+            if exit_code == 0:
+                break
+            time.sleep(2)
+        else:
+            self.fail("Timeout while waiting for web2py")
+
+        # With a wrong password, the site page redirects to the login.
+        self.assertEqual(self.login_admin("wrong"),
+                         ["login: 200 None", "site: 303"])
+        self.assertEqual(self.login_admin("buildroot"),
+                         ["login: 303 /admin/default/site", "site: 200"])
+
+        # A second start must find the running server.
+        _, exit_code = self.emulator.run("/etc/init.d/S51web2py start")
+        self.assertNotEqual(exit_code, 0)
+
+        # Stop the service: nothing answers anymore.
+        _, exit_code = self.emulator.run("/etc/init.d/S51web2py stop",
+                                         timeout=self.timeout)
+        self.assertEqual(exit_code, 0)
+        cmd = "wget -q -O /dev/null http://127.0.0.1:8000/admin/default/index"
+        _, exit_code = self.emulator.run(cmd, timeout=self.timeout)
+        self.assertNotEqual(exit_code, 0)
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
