Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF6F606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 15:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=H538PK7R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=trabucayre.com header.i=@trabucayre.com header.a=rsa-sha256 header.s=mail header.b=PrBRnWwb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E69840553;
	Sun, 27 Dec 2026 15:42:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OwRkgIC6g1gE; Sun, 27 Dec 2026 15:42:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 94D9640541
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798386174;
	b=KzkDOWrooZx6YN3G/1Qcus4JHZxfmReyXeItprar5opkUtbRfpMcZJk/w9BRNfwYlkue
	 d1eh4Ehw+5SNIhr/vDFmM4CND1HkHDf/Cgqjc5kBIU5grjkzbw9wvM/Qe7H0HOjJIJIVn
	 ZgoUdS1EjVui5BpQkBnN0fCltlC6Xh5L99/TbiMJ9Rl2mGY12JnIF4xJPsSjm7lg6Qf2T
	 AFJaa0Y18/JsqT9pxl5OZ3puPp/0Nm+oP0zS3I86/M7xqnhuWlyDZ4J/sByuE3yL1eJUF
	 13x7q9HXnjaFzl9jieqLJUICDDbB3dBmO1a1nY9gxVMKmRLZehVNanqu9ev6zjkEwZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798386174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Date:Message-Id:X-Mailer:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=YwNOk1oxqLBab2LSAcmd3w4TFY2VRznbm4HIFnmOik4=;
	b=eytN6RsGwYTgD/SNoVCwfwvn6IMGOfQj1dCknQ8+EN9YOlEtgBllOqHfVRoM+qyuoZiM
	 MwSrg9LSwFSexrsswz1Z/u3T35TsWH2WJBbsG4lznNfd920+hQoSgG5LR0rzMlgTJLMf9
	 yMSskGzMkB1kmiE2kJRLcbqXlUnPj94OKLttxv7r2h886K9/bq40A04sQvXi1/wGf2j67
	 xNqKcx1/URfXhqSRMwiBQ0S9dmKCO3nbjGEMWNRxZyJUg7Ke0kIgJ+dfEHRBqSY71+RT0
	 OPQMyA7ThLJfRnfjtMMDiTKFQ+81A3AFl2ixOGk080RQ59fDjHWFoFVA5nMOsOIpdyw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798386174;
	bh=YwNOk1oxqLBab2LSAcmd3w4TFY2VRznbm4HIFnmOik4=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=H538PK7RrtJ7Tw+OLD8YE0dl06Y2XlBxiJ6wL4o88JSnGCJ5jIWRj3dBUfAEwXNEY
	 9s5MC5EDm4xm+zGIOQzh2cgqKxmTDfWuhYfQbgVVYqSfeF/Po/baKkfYqgiWiSaCFP
	 5+eBE7Ac/6qlXlT7chGqIfjjAYq+e/eANVv1nyidRFaK01gplV8WaH2GTrcvMNDWZ0
	 72yOAMLzoPJT/kQ8YZ+OViNXJ8LB9SHOdeG7WbhZZiS+GM3ZugZcVeUithakvzVCw3
	 X6B5/KNo23wf59Uz1Fe4APXtIImreThGRQGuL5LF7iJzP3ErIn4ME9hnUQ+VYeY+7P
	 RVwqrUn6+qzBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 94D9640541;
	Sun, 27 Dec 2026 15:42:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 52A59D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 15:42:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 03BB34009D
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 15:42:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DRYGheAedvKm for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 15:42:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org DDF3A4007B
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=54.37.254.54
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=54.37.254.54;
 helo=kmf2.trabucayre.com; envelope-from=gwenj@trabucayre.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=trabucayre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=trabucayre.com header.i=@trabucayre.com
 header.a=rsa-sha256 header.s=mail header.b=PrBRnWwb
Received: from kmf2.trabucayre.com (kmf2.trabucayre.com [54.37.254.54])
 by smtp2.osuosl.org (Postfix) with ESMTP id DDF3A4007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 15:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=trabucayre.com;
 s=mail; t=1798386169;
 bh=pIS9SHEZqvwRsgGj8z0Tu3dVqVB8Y2wBTlfmnXgps14=;
 h=From:To:Cc:Subject:Date:From;
 b=PrBRnWwbB+26ALxA9KpjvJ7851Y9fSMfISBb9S1mW7LhcHxusSk6/FrFkyef3moWH
 kNhyqZgmVt3ZxGSWNhXN4DRjy5DECuAW1pF/6qD3AZhSI7gPg6wvdA/7euqfDlUUEx
 0S8U6A0jVAUtw9ibGl4AAuXvo6GRjHVMgPwOrNq9DIs/t5kZsgr3KhFIKp8R4HPZGg
 XQpnEDS4/wiJI5so5GqIpkS7JboNdUX48StV2SKyNMiCA7I4zTVSHh0WX/knO3KNL1
 c6XIQYh8mgMAljeW9M5Ylxv1ruLNlbqFbsZ5vv9AXoAA8CiPuoJDBy+OxABoUhpHNn
 /6yrFxsyWZ85g==
Received: from kmf3.. (localhost [127.0.0.1])
 by kmf2.trabucayre.com (Postfix) with ESMTP id 05F64160004;
 Sun, 27 Dec 2026 15:42:49 +0000 (UTC)
From: Gwenhael Goavec-Merou <gwenj@trabucayre.com>
To: buildroot@buildroot.org
Cc: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
Date: Sun, 27 Dec 2026 15:42:42 +0000
Message-Id: <20261227154243.200670-1-gwenj@trabucayre.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/2] package/gnuradio: added
 PYBIND11_USE_CROSSCOMPILING to avoids failure when host and target size
 differs (32-bit vs 64-bit)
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>

Since pybind11 commit b628443ad89b6c3ca2c5304613d66d0bb72d193c
(and its commit
https://github.com/pybind/pybind11/commit/9b3a2000653a002abe0fe96ce8bd002f9a67f3d4)
when the host is 64-bit but the target 32-bit, gnuradio fails at cmake
configuration time with this error:
-- Found PythonInterp: /somewhere/buildroot/output/host/bin/python3 (found suitable version "3.14.10", minimum required is "3.9")
  CMake Error at /somewhere/buildroot/output/host/arm-buildroot-linux-gnueabihf/sysroot/usr/share/cmake/pybind11/FindPythonLibsNew.cmake:224 (message):
    Python config failure: Python is 64-bit, chosen compiler is 32-bit
  Call Stack (most recent call first):
    /somewhere/buildroot/output/host/arm-buildroot-linux-gnueabihf/sysroot/usr/share/cmake/pybind11/pybind11Tools.cmake:44 (find_package)
    /somewhere/buildroot/output/host/arm-buildroot-linux-gnueabihf/sysroot/usr/share/cmake/pybind11/pybind11Common.cmake:243 (include)
    /somewhere/buildroot/output/host/arm-buildroot-linux-gnueabihf/sysroot/usr/share/cmake/pybind11/pybind11Config.cmake:257 (include)
    CMakeLists.txt:321 (find_package)
 
  -- Configuring incomplete, errors occurred!
  make[1]: *** [package/pkg-generic.mk:263: /somewhere/buildroot/output/build/gnuradio-3.10.12.0/.stamp_configured] Error 1
  make: *** [Makefile:83: _all] Error 2

The solution is to updates the GNURADIO_CONF_OPTS with
PYBIND11_USE_CROSSCOMPILING=ON to prevent pybind comparing host and target
pointer size.

Signed-off-by: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
---
 package/gnuradio/gnuradio.mk | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/gnuradio/gnuradio.mk b/package/gnuradio/gnuradio.mk
index 5d69201db1..e0282826a9 100644
--- a/package/gnuradio/gnuradio.mk
+++ b/package/gnuradio/gnuradio.mk
@@ -126,6 +126,9 @@ GNURADIO_CONF_OPTS += -DENABLE_PYTHON=ON
 # mandatory to avoid pybind11 to overwrite variables provided
 # by gnuradio and buildroot
 GNURADIO_CONF_OPTS += -DPYBIND11_PYTHONLIBS_OVERWRITE=OFF
+# mandatory to prevent pybind11 from failing when host and target
+# have different sizes (64-bit vs 32-bit)
+GNURADIO_CONF_OPTS += -DPYBIND11_USE_CROSSCOMPILING=ON
 # mandatory to avoid pybind11 to force libraries extensions
 # with a name based on host architecture
 GNURADIO_CONF_ENV += _PYTHON_SYSCONFIGDATA_NAME="$(PKG_PYTHON_SYSCONFIGDATA_NAME)" \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
