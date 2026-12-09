Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7C4606A323
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MdNFr5/E
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1EDBD605D1;
	Wed,  9 Dec 2026 18:11:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6HbbiC8_BeGd; Wed,  9 Dec 2026 18:11:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2861D60685
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796839912;
	b=mfw80908q/p5SlrrqVoQn25669rO6ortso0qiv1RlkMUavNYiIOnm++MDHFaLwx4BAC3
	 7qqdWSbFekCUHJ0I++H58TRMQOyWws4f1XGoMRW8rMNKfXB81TVvUmlwrUCreqfhO6Kyn
	 rbhAzoWwRJjmXf+0dBSlTrJcZPJgZkUTKpD/7dwq2mVo+HboKn0mRYP+oW16FqyFjjgpp
	 4V2SDbxAyjfI4DxdEETAqoO/S5CEzrkfuMvdoacSmuPqp7IeyRTTJXxFFDS9mK1CqNHyT
	 2Pt82MW7zPkYaAktYbZbEbvOMjQdOJyIbtZQAfl/6wy/AZZNQXfB69cGyEDYct5q75A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796839912;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=jPYIDJDWkKgVqPBMxNynSii1dEVOiNqu5QrHu88HPck=;
	b=mqGdnzBsINSi5BrgzSPpck+LBHizpofQyD3ZFWy/NCQaWCqwwsnGXWdpmjGwP4M75VF5
	 JbERfmWfEP6cKER/kuM+RUTLap1glaXeEctIGMlIysMhT0yd1FjSspIwVKea0OIxCbJAO
	 RBvQEdbxh0KDu5RixCZGLxjUbYN/7SxiEQ1JaoZlZRWQPFQ+q2kmdDLGQMHywIfs75nTc
	 MyeQTNvPJmV42WYx7obBEZg18XPP13P0kQVOD3y+i1GMwiOakvPSgDR4085PLMpO6biHH
	 44yos8lD6I+4+/KW3X35Yl8gT32JOj05jyGPt57Y1tgDgFwQKmshzRkEdlKAlaiOW3w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796839912;
	bh=jPYIDJDWkKgVqPBMxNynSii1dEVOiNqu5QrHu88HPck=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=MdNFr5/EI27mKE2CAY2+7+PxLF6HaLUL1HT65I92T34KU3bG9yh4M+irdGtAB+Q/f
	 yOUQbRn4clZl505hqwbloOWady9NhWGtmDfCpdYiFi8ZTX9gX1XWMIzMjaM5JHQDQ4
	 SMR529Rw6dr9b0cKrqfoK8rw9d/0cYBz4FSCa2KwXMVn6ztGSmEh9d7o3yEy5d3Nom
	 JlVoiDV9eRCStbPjWrLM6PVm7tcnSPNggWRXMUSnNwzLhOKDKc33/GXSOu1KJU6PIH
	 DLLNK+98YVmtGBa0hhz6ZrVFGc/5OjzFrg2JM01YvdfFyLgi1Q0l0xR5upuU6heB7M
	 OrP/CPXEi2PkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2861D60685;
	Wed,  9 Dec 2026 18:11:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 408351BF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:11:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 26C53406DF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:11:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lgL2PfVx6gb5 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:11:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B2389406B2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B2389406B2
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:11:46 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796839904; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:k6TjjW31yQXLICKbMsbD7arPrego
 m09M/1WiPjx82jB8KGjYS/r1RF47KwCi7xlT6s+peiSAH6Qi6gDLo49hacMPiNnICKHbuNy7Jea
 0PhOqgkH60Q0VhfhWXb3rDw2MxZ3uEQO0R6KNqGtNxifZ+tezCFUDEVqzCdTQYv+XOtPJ+DUFC/
 lF2E5T8e/qqcJKufVcAd4/y7jNtoufAje6mPb39QGJrRZh5J6WbW82Ovl0/A+U7kWN/2WBtjGtP
 xOvMj6lMMOLqFuOCjw/fn8F6E/Z355i8o/gmGRebtSWpDCrNS9dpmCGY6M+pirClAdI14PwIPLL
 tvlSPcz+VmEcnQ==;
Message-Instance: m=1; h=sha256: 3PNjQkcmWkXakkgdn9PrllIwXPbYyOzLz5uqi7FH2YU=:
 ZHf+Sopv9EgIZeLfKvIHuSDfP7MpkJhcYjvveTrRJuA=, sha512:
 ab6xPeIqwnjC1LQJZ0OtpC0KQ3i8oGCwPZWT0cbl60Fe1zA8gqgGA+Je/3HQg+rkIKcbEklqgE8+qXNneyYFdQ==:
 lXBbcxcBp7gH4QW+C37qo4eJOoMf30953oc8DtHKoI/4jogv1n6CrA+ZRepXJHGDvUX3mr8v3FNMf0c3fDP9fA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MowKc-1yEHSY0HhG-00jlZr; Wed, 09
 Dec 2026 19:11:44 +0100
To: buildroot@buildroot.org
Cc: Marcus Hoffmann <buildroot@bubu1.eu>,
	Fiona Klute <fiona.klute@gmx.de>
Date: Wed,  9 Dec 2026 19:11:31 +0100
Message-ID: <20261209181131.2983654-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:j1Zx/nbBlh1DxRtPPg0QZ3ehwikcDKEGS5Dvq8Y+7VVUEk7xuAp
 EVc0E+wF/Lxhl0vJEq3+Z/mW1HoA2nrlrhcNwtBo+WCCgKDKh3NCJKoknET6fvAhseJqbS8
 9mhPXQTt2ddGv+nNqKl98DjsCeRjkbpk33aY4tIgDhpgPz/t3YAD4E7cg3DJW6hiw6qZjAf
 fH4cXPrux1Cw8/+HycEOA==
UI-OutboundReport: notjunk:1;M01:P0:zbBBQSXs7f8=;S3wqVgUtBH6iEwD/Q5u9E52zKJI
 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
 5lyXNeP7GEFqWqjj70ZA8rtZjdx7ubve/6EDw==
Subject: [Buildroot] [PATCH 1/1] package/tpm2-tss: select
 BR2_PACKAGE_OPENSSL for FAPI
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit d817e34fd835b0a228d3bf7e4339bb40f68eb507 ("package/tpm2-{tss,
tools}: fix Kconfig logic for OpenSSL and mbedtls") introduced a
config warning:

package/libcurl/Config.in:1:error: recursive dependency detected!
package/libcurl/Config.in:1:	symbol BR2_PACKAGE_LIBCURL is selected by BR2_PACKAGE_TPM2_TSS_FAPI
package/tpm2-tss/Config.in:37:	symbol BR2_PACKAGE_TPM2_TSS_FAPI depends on BR2_PACKAGE_OPENSSL
package/openssl/Config.in:15:	symbol BR2_PACKAGE_OPENSSL is selected by BR2_PACKAGE_LIBCURL

As tpm2-tss can now be selected with BR2_PACKAGE_OPENSSL=y and
BR2_PACKAGE_MBEDTLS=y the simple solution is to select
BR2_PACKAGE_OPENSSL for BR2_PACKAGE_TPM2_TSS_FAPI instead of "depends
on". The "select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL if
BR2_PACKAGE_OPENSSL" of the main package option will then apply as
well.

Fixes: d817e34fd835b0a228d3bf7e4339bb40f68eb507 ("package/tpm2-{tss, tools}: fix Kconfig logic for OpenSSL and mbedtls")

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
Sorry I missed this problem when applying
d817e34fd835b0a228d3bf7e4339bb40f68eb507!

There's one thing I don't fully understand here: the "symbol
BR2_PACKAGE_OPENSSL is selected by BR2_PACKAGE_LIBCURL" warning. I do
not see any "select BR2_PACKAGE_OPENSSL" in package/libcurl, only a
"depends on" for BR2_PACKAGE_LIBCURL_OPENSSL.

 package/tpm2-tss/Config.in | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/package/tpm2-tss/Config.in b/package/tpm2-tss/Config.in
index 66088acc33..4bc9dd2756 100644
--- a/package/tpm2-tss/Config.in
+++ b/package/tpm2-tss/Config.in
@@ -37,9 +37,9 @@ if BR2_PACKAGE_TPM2_TSS
 config BR2_PACKAGE_TPM2_TSS_FAPI
 	bool "FAPI support"
 	depends on BR2_TOOLCHAIN_HAS_SYNC_4 # json-c
-	depends on BR2_PACKAGE_OPENSSL
 	select BR2_PACKAGE_JSON_C
 	select BR2_PACKAGE_LIBCURL
+	select BR2_PACKAGE_OPENSSL
 	select BR2_PACKAGE_UTIL_LINUX
 	select BR2_PACKAGE_UTIL_LINUX_LIBS
 	select BR2_PACKAGE_UTIL_LINUX_LIBUUID
@@ -55,10 +55,6 @@ config BR2_PACKAGE_TPM2_TSS_FAPI
 	  https://trustedcomputinggroup.org/wp-content/uploads/TSS_FAPI_v0.94_r04_pubrev.pdf
 	  https://trustedcomputinggroup.org/wp-content/uploads/TSS_JSON_Policy_v0.7_r04_pubrev.pdf
 
-comment "FAPI support needs OpenSSL"
-	depends on BR2_TOOLCHAIN_HAS_SYNC_4
-	depends on !BR2_PACKAGE_OPENSSL
-
 endif
 
 comment "tpm2-tss needs a toolchain w/ dynamic library"
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
