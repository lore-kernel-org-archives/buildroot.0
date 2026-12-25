Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFED606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NBBXpjMq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iVqtcwzu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76F1C4052C;
	Fri, 25 Dec 2026 15:36:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gMltDpDRQKxX; Fri, 25 Dec 2026 15:36:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1A34840705
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213004;
	b=oUQY9/UzEy1JFb/pL0E53C8t023/Y23+YWkV/6PqJSe5E1WsxhW+UNRCf65bgbJ/2eCm
	 B9YWiWmgpcG5di0fa2jPElm7D+p5+g5coGnMw87ezupdv86hi1t5xLoHWvkkgJt+w+exf
	 1oX9oocW9Uf2jSbn+ITOaURIYiOmpxqgRMPP6+YPineq7GSoP1t7pRQkwesgzUJHPz38g
	 dXvp1Vl6SSlBijop5K/Cu203yd9YA3k1lrs/41Xic4RDdxoZEw/GjBplwTLZ9THkFaGoK
	 CvVroO2MtEHLGvfjUq+7fdU71OKVwif3jcqLeuYXk4ScWGmMJvGFSFD4HQL0yHxa6NA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213004;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dOz2xqQphOYwzkzLM7xs6GnbRgwnul9BZ6oAL7aWLmE=;
	b=qMeLoiK2P8KEWCLe96EjX0XuBOHYfGmaInhFb15lTGoSYfem1RtcnW2nkvjEJOQBlaCh
	 +a+9e+mGMlVHRIiGI+nIv/mIY7HEwb1xcKrEH6imTsRsRVjbJidv4C1sCSXmt2s7VQQhu
	 Htk/mV5H/7HzwakZfXStnEX13Ywb2X6Ld3SeY9yLx2GvvZe0YoChl47lFLCJk+EsM26LT
	 Hmpm9Q3GFmI+EkczB6tzJb33SP+/s2+Vn2Bl4uThn8FzW6QRmRL9wpc7tsIrRLLnYiinV
	 NQBV9URTbMAjB/Fk9xokN/Pzrp1Ku5+M3yOG1xfBUgHz7KJq5U+Mi40yE8Er+E9+C6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iVqtcwzu;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213004;
	bh=dOz2xqQphOYwzkzLM7xs6GnbRgwnul9BZ6oAL7aWLmE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NBBXpjMqNOmsrxj1MONY1MkSlmSaxgTkHR+jFPz2U/SiJX4Li4Qjj6dHSFl762yGU
	 2egrAcBFpDP4kVKIScOdsfzPDfVrgpz+fJHDHJwUghIPYqQ3AN4V5NP4P838KQsLlc
	 xrL96mmRt41TzszIbL7Tki+CcxpdcPjfT1Q/4Awe+WJLRWffbIXR64mpuea7gLzKnQ
	 BaeVkpQRaHfkWz+HMXCErxIpx8/oQgO8Hzbt/VxkkrmE/a7wj96rh72o5YeEanshgJ
	 iopOfSv6Wb8iMcfywuPlsKlYPNejyDRYCe9Lf+ETL57BDYlXo+y810OGGXwyUBC6XW
	 9UKkIR+vDJTmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1A34840705;
	Fri, 25 Dec 2026 15:36:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F161B3C4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E357E40510
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aw7MKA3zEGBf for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:36:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 919ED404F9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=iVqtcwzu
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 919ED404F9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:36 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7LOxyCzpct6mh7LOxFZAW; Fri, 25 Dec 2026 16:36:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798212994; bh=mKASZMjN8V4p9e81oXYzWR/73CBGhPF8B/VeQck4000=;
 h=From:To:Subject:Date:MIME-Version;
 b=iVqtcwzuHCxwDlc+Gd2Apdp+xrVPx53f+h2n18ShIePZFeVvuoQxKmpQ17xMTn6PF
 RyaNA7l2zs86WDI1TnMOGKVn4nglJ/uIKSlGE8F06SL8x/iUtTCddBMfr3O0Jcm+iH
 d1Qpa5aYTPgVRdMkN624Ud9zaVWvCEaciCIxB1VoggR9h+s3tY9Ez6pwgLR/8Yr4Sj
 ameS7dLNXzjEtqMyFpTz+P/mZhBIOVx3zEo9m6WDBcTj31ZjPSkkW5eONyeg3zs1bP
 YzgR5HN38dTLTJqtWxNpAUWKsuAg/7UjnIxIUiagtlyvgqQ5wIn5M1Oq8LfbNd+JEW
 AibuepN56cIHg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 16:35:58 +0100
Message-ID: <20261225153608.1475408-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHilEMmoOdL4Z03m+9jC1sEVU9zmiryrZBDEHkWL6iq+uVb6qxIxVMODm5oBdzSGM/rovkxlzaoRd6+31dr9N6LtM8sWC14m68RAzGRhmgJ122JrvD2h
 BdvmF7HCY7fFwwuYKR9HMPh91DsQN48GLNJ945RRFzIzr3xREN9puD9SSOvAkP4NHvcqNDojMVBDioBmsEq+b13ddHXHpyeMfLlms+F3vzCVE62byDpkUqzK
 F35elVxUduv078U5SyJWdw==
Subject: [Buildroot] [PATCH 04/10] package/dbus: check that C11 atomic
 operations link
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

Since the bump to 1.16.2, D-Bus uses C11 atomics whenever stdatomic.h is
available. On SPARC v8 the header is present but libdbus fails to link
with undefined references to __atomic_fetch_add_4 and
__atomic_fetch_sub_4.

Check that atomic_fetch_add() links so D-Bus can use its existing
fallback.

Fixes:
https://autobuild.buildroot.org/results/f13197fb0222faebfff8bdce0be791019e19a43d

Fixes: ef2c002141e1 ("package/dbus: bump to version 1.16.2")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...heck-that-C11-atomic-operations-link.patch | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 package/dbus/0001-meson-check-that-C11-atomic-operations-link.patch

diff --git a/package/dbus/0001-meson-check-that-C11-atomic-operations-link.patch b/package/dbus/0001-meson-check-that-C11-atomic-operations-link.patch
new file mode 100644
index 0000000000..7c4f673f3c
--- /dev/null
+++ b/package/dbus/0001-meson-check-that-C11-atomic-operations-link.patch
@@ -0,0 +1,41 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] meson: check that C11 atomic operations link
+
+On SPARC v8 the compiler provides stdatomic.h, but atomic_fetch_add()
+needs a call to __atomic_fetch_add_4 from libatomic. Check that the
+operation links before enabling C11 atomics so that the existing
+fallbacks are used if necessary.
+
+Fixes: 88b57499846a ("sysdeps: Use C11 stdatomic.h where possible")
+
+Upstream: https://gitlab.freedesktop.org/dbus/dbus/-/merge_requests/620
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/meson.build b/meson.build
+--- a/meson.build
++++ b/meson.build
+@@ -757,7 +757,6 @@
+     'linux/magic.h',
+     'locale.h',
+     'signal.h',
+-    'stdatomic.h',
+     'syslog.h',
+     'sys/prctl.h',
+     'sys/random.h',
+@@ -779,6 +778,16 @@
+     and cc.has_function('backtrace', dependencies: execinfo, args: compile_args_c)
+ )
+ config.set('HAVE_BACKTRACE', have_backtrace)
++
++have_stdatomic = cc.links('''
++    #include <stdatomic.h>
++    int main(void)
++    {
++      atomic_int a = 0;
++      return atomic_fetch_add (&a, 1);
++    }
++    ''', args: compile_args_c, name: 'C11 atomic operations')
++config.set('HAVE_STDATOMIC_H', have_stdatomic ? 1 : false)
+ 
+ # Can't use cc.has_function here because atomic operations are not
+ # exactly functions
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
