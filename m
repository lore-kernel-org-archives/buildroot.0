Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AA7606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qX61DAWR;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cgJ5kEnm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9877E404F9;
	Fri, 25 Dec 2026 15:36:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G-cr7Gm84B-0; Fri, 25 Dec 2026 15:36:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D073340510
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213002;
	b=cXMQrGC05PE7u2WHy5qjyO3D+HhhN3d9tna5j8ORuWIdAmyTt6zxalEzzAnA+a6NR+yP
	 OdvlgguD94d5rwDu3lNK+yM1rdAmIFnpT0BNMr4HV5g5wAKtMNe3CmiE+obZ3juwu0/43
	 AIIlVrEYE+GhThNfRA5zKZGvoibnnL0uSUpzZeT8dvs0sMRxhrB98DEqbiuR0wonUsiQP
	 ykCbqLoVaK0t7baA3qFYkzhCc7yi44SzTcBWedHYVeAPNqUqUA30NG/H3iGmfCHVHAp7A
	 MkNYam/7GVjdGYfnx2MTaKpieWhrWvA1fgqq3YRPvGx958lNTpCGEIDsbvTdXwdzSSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213002;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dPd6OLp5d+ABYxucfSzIhNvoeBW5mikpvQDYq0GROjA=;
	b=gC+Oa4KbDyo5E/IyeLVqKTUs0l0tVINfE1Gy2nzCr6BHlboq1qPFJEHCdVCLGzlYKs9F
	 xAdjhIBgK//aLAtr5bkyVnMtOMYzgWIP3uwzqt7WvDmIi4h41LR/jIgd+600VF8f7qxhA
	 /M9SSGdahDEleqk7DivVbw15fw2Sj6RaW4jYRowR/jXSEcEt0supWrwrMzEzdkli/bLqF
	 XgWhZXLQqZsXbjkqsXIfTFtqFexzc56U6+UnNs4L3ehfHPNNLq1Q3J6VJta+0hbf7Wu0l
	 /wwXO3u6ihVwo5ZXARVbeWGC9QFcNVjzjBYKIkRw5CKLWnVbkmTXpojjgpnP9eeC44Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cgJ5kEnm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213002;
	bh=dPd6OLp5d+ABYxucfSzIhNvoeBW5mikpvQDYq0GROjA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qX61DAWRs8jXfBpGQhZtDjSUaGTlnE+yI2BXXYDTspvS5nJHouByJvyNRHvHPv9Ob
	 YAMCkJ3x6lKnd8PkGZIz3Mgr3MDwPJj9UgTHykanDPwxxcb5wqoUjlya+q1sbK0Zcv
	 BJtkAQn0QP7/rVTMQx6EHiBs+7T2YPxFi0MxkOUtb7TbK7xn5zA//AvkUqd+zETujq
	 KpMRwj6+aHMYS7JLkq1IcPoylA+LSHF/Oy7D+K0+QzM9IaDYjat1E1Zh8z+j6ftgsX
	 i7HHGBdIMWEobNdc4iH4KH4OGYePAU4AJW7DPhbf5rnFTjgN+OLfEADZ0RvHF/mGT9
	 5hGJqfZ6JNpkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D073340510;
	Fri, 25 Dec 2026 15:36:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DE46D6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CADE34052C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kv76sJUoiQT6 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:36:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 91D2140510
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=cgJ5kEnm
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 91D2140510
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:36 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7LOxyCzpct6mh7LOxFZAV; Fri, 25 Dec 2026 16:36:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798212994; bh=EzQ2AJi2bwb/xB6Bshl9BTl0RDCnJdQ8v35L5x+LCkU=;
 h=From:To:Subject:Date:MIME-Version;
 b=cgJ5kEnmAOAg3O0FiyqlIhQmbAFHbmPdhFKbe7XR3QK1cJQAysiE7utWPl2YFY3Aq
 OkPKZRrb6xplGdJn8kI08I3G/UTPt8Ra+dDiIY3hgwHqticNlukYkQqpz+gypTrf0Z
 Cvk4nNlAHNG6IfGoNGD/sNgZgfTmkgGt+LxJTr5GIBAjogqqVJVWjAndLeZgWYX7g8
 PplSWL6seMVTPCvKWb6qof6s/6uxeYWWiN+SQdpVYbbOPN0VZNwXUjznrSKr65IIQW
 ryzz6LPqFAkaFFia7xjrjnTeltiYK+ozPyYYoteQ0E6yYZl08YWriapJsydYsBznYh
 gH23HL1gzb1eg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 16:35:57 +0100
Message-ID: <20261225153608.1475408-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHilEMmoOdL4Z03m+9jC1sEVU9zmiryrZBDEHkWL6iq+uVb6qxIxVMODm5oBdzSGM/rovkxlzaoRd6+31dr9N6LtM8sWC14m68RAzGRhmgJ122JrvD2h
 BdvmF7HCY7fFwwuYKR9HMPh91DsQN48GLNJ945RRFzIzr3xREN9puD9SSOvAkP4NHvcqNDojMVBDioBmsEq+b13ddHXHpyeMfLlms+F3vzCVE62byDpkUqzK
 F35elVxUduv078U5SyJWdw==
Subject: [Buildroot] [PATCH 03/10] package/libglvnd: fix build with
 LinuxThreads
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GCC accepts __thread with LinuxThreads by emulating TLS. The assembly
dispatch stubs reference _glapi_tls_Current directly, but GCC emits
__emutls_v._glapi_tls_Current instead, so libGLdispatch fails to link.

Use the thread-specific data stubs when the toolchain lacks NPTL.

Fixes:
https://autobuild.buildroot.org/results/1f529512443dd6406108b9103a2b2315daefa114

Fixes: 0378e2e5d9ce ("package/libglvnd: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libglvnd/libglvnd.mk | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/package/libglvnd/libglvnd.mk b/package/libglvnd/libglvnd.mk
index 6e375e2e63..413f8c3061 100644
--- a/package/libglvnd/libglvnd.mk
+++ b/package/libglvnd/libglvnd.mk
@@ -20,6 +20,12 @@ LIBGLVND_LICENSE_FILES = \
 
 LIBGLVND_INSTALL_STAGING = YES
 
+# LinuxThreads uses emulated TLS. The assembly dispatch stubs need
+# native TLS, so use the pthread_getspecific() stubs instead.
+ifeq ($(BR2_TOOLCHAIN_HAS_THREADS_NPTL),)
+LIBGLVND_CONF_OPTS += -Ddispatch-tls=false
+endif
+
 ifeq ($(BR2_PACKAGE_XLIB_LIBX11),y)
 LIBGLVND_DEPENDENCIES += xlib_libX11
 LIBGLVND_CONF_OPTS += -Dx11=enabled
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
