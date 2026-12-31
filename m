Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C400C606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 13:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fwnpWQ+j;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=mIMBfD60
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A142A80BD2;
	Thu, 31 Dec 2026 13:50:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6uLWq1Qlei6o; Thu, 31 Dec 2026 13:50:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BE09580BA6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798725026;
	b=AcHRksERA/Ysm5b/u9JJdStASsPUzSvQiWRhYq53EQvgUq/GUl2bbPTX8CsQXa/yJ9hJ
	 e60ynuzwcAopi8YPVLFcpogo0bywRyIhIsr11RfflGR02tAtJEy7jB9252nuZqrSVz7wT
	 LKXAKbS9CFtpnk9jefUJj1x9r5v5eS/RHa5tIExYHQ7lXHxIlR0v62G4belbjwiHvYjq5
	 9mFhQNX3opVV3pV2CoGieehVXPrPpIPlWaY118GlsJadOJoO+acNgUqDoygaJfy11XHJO
	 rhEeHwnTF0cweuzCQWSBBr2TJh7zi1dAbRGPFuudH2cwZzUiC3REl57zqB5/MpmvZQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798725026;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9p5N+mzIDGO6ybtIexyob5/B+TBI/tz8bMoBn85FD/0=;
	b=pim5WhycMJt9CSDjo0UCJzcxIIpL4zhm0qaKxMjx9GAihB8SzoFx/2PX4SVzWSrLzT99
	 FznOTwhE1NMEGTvKGv+d/N6IFeoFTl3LB0O4cYhkxMXyYAMLt6Qp54uUqAaKqCTGSnSeg
	 Y6aEdrE/CjzcZJjCUOagp8ffhHFd95mToB1tBLmUY6l2M4CU/8hokCaF1CRdE6J5qlZeM
	 g3/0hGGpWgUNYoPFYuMqmEodpcmvUJyCwUAUG0AACkw6pE01jQVJDRjKssUs6hyZZxXMs
	 4Kzt3aKu1Vpx4efl9caJ+NfRuh6cDqlxTMs9EZP64BdlAyHuafvq7cKEOIj+CDgi/fQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798725026;
	bh=9p5N+mzIDGO6ybtIexyob5/B+TBI/tz8bMoBn85FD/0=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fwnpWQ+js4D/ZijvZufvfE86QkLS5gi8LlD0dsqfr5pQKvKj2Ig0lBq5nPj3MgWPi
	 +0rpNDV06Cao8WKilDsP31pqyWVw4zXbjB6Fxbc8nrbC1JDcutR8iO/SXy4fZ81NOE
	 CHIJ7OFXz+RqkpqFml03o2Zgl0eosbp6NEemhrIug+h06otEgm5UQ7gXGD35BTp/x8
	 +gZd6CnwjRYSMUuU2jyDjaTYkwEiyHsO8hK8t5c4QJB7Eh0VrvuVmda4PGpOJQcYdh
	 g2LKvJV8hnOGc3U9cxIsy/S6zkYx2qnRsbIyVJTU3GAalfsdvqtU5H+YrwKGTlGbU5
	 m+vR4pt6sSL3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE09580BA6;
	Thu, 31 Dec 2026 13:50:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id AB5AB3C4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:50:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9108960726
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:50:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K-NQfxcO2fqD for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 13:50:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8E587606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=mIMBfD60
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8E587606EC
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798725019;
 bh=awS3nFArYm72P/eabaPs/DnZ19shMZ0Yd6ItnIZ2BWA=;
 h=From:To:Subject:Date:From;
 b=mIMBfD60GBbxGKEi1JHwgvrWqIA+SL8HaqEtpyROG4siAbBzirb6Q/EUzuMDh9qF1
 9QHbnPol15ci+MbiBZEhzS4KiGw2FDK8LV3nSorT1CS7IlCsz1aXk1zHimPsxXEhiZ
 hQuDYzd5XobVAcvF0VDqEffHEEBQC7fBF+rdEW3jm06qbaw980M38po4ck2UaJA009
 /CyfTjoLsH5EnO9f6xWc4+JWDFaYEzbRt9tLoEvcvuD7vNuw8jKdDMkjJhOReNry7e
 xB3pOXYcBZ0kLDTRyQfB8bKC4hNLHbFIIyC1Mn3LWJfz22fM+21eiD1YjcPsD3rFq9
 ICMDQkajAGtQA==
X-KAS-Sym: v3:f51bdf72230551df:sa5g6DgtpjPL/POdk2boGHvHFXoAN9ztXOUCpy7ANaaSm
 wlD2rFo8EWDtTigkp1UrbMHRwbGPDHaqlsXHc8YWkYLCNZYMWqXQHpS9Mywy3kIqhavstv/4Sqa
 uyUQgliyO6RfJJlxdsC8emkMwCR94drBTMBGOUq12oPLL3Tv5lipEMqIvqqZwBYshzRqQCR8eZY
 FWpIPxmAi6g9l33QSZubhRFxE/+KYNYRUtm4+6KvZL3jak/onOUlgkJrk4/lDbwLNUXYNdlyaed
 mYvXI+Gs1xJiPPeli909PoqPPQnkFxl/6TKRjsw0ppUj00QE9DaKU6nmYHVr9ayRDaNbq5mg==:
 7pvVvWmQ7JLlMYMyheLw7cvyuyy6dig4QTy/jMuIFtJSVW1OmlTZiOARU2OFwbYWeyG6yEzLe3m
 daUKVAFFbl8ogmdxMvasvbN4YLiGz0EoPUOTtdpe3F+KZSY7sUAU3Rr6eJSsyCg/P/B7bmkGcgL
 KbmrdpNx2f9VsdQ4aAF/+MJ4+cdWmhSU1v6QpN5y/H0P0ME9S62UFMiQNcitZ53g4hn993T6VAT
 bSlxz9Mbex7XneUiIFkWuX30FWvskmW7aTHppxMayOIZ2OxWhHiXGqxqwnW19w0r64+MJMLHp5l
 9wUkqHh6etQJW5i1B5mg9nbLypHl04RT3xkbsa8geYf2PPGRJ1aI5reVdcVh75YUMK5P5eb7MX7
 UK9ledCdgUZdJXAYdSiT/mkaLQX1D4LL5QjA5EXzTHfHNvtphT0DhiMbpVlOVBT8OoRFmdKm0KX
 Gtlsy42WVnlbKOw/sqqY+neb7mvHlr2Vx3w2BqJBmfj/4855Ilp9O/NXl5yKSbqMA6h90X9XRVM
 kODjOAzQbY8JIlG8VmbetY7By7v6yfAowTW6vr1NDBm/BMA8UzjBOQb4H4mBMzwGoKGLemXricE
 9g7i
Received: from fli4l.lan.fli4l (p5b3a0e37.dip0.t-ipconnect.de [91.58.14.55])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id A9A8EA4C2CA1
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 14:50:19 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:47102)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjGXr-000000005qf-0Mtq
 for buildroot@buildroot.org; Thu, 31 Dec 2026 14:50:19 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 14:50:19 +0100
Message-ID: <20261231135019.408621-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] utils/bump-stable-kernel-versions: fix
 handling of two-digit kernel versions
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

The scripts sets 'set -euo pipefail' causing it to immediately exit if
any command has a non-zero exit status. This is the case for the grep
command that searches new hashes with a two-digit version number, like
7.4, using a regex expecting a three-digit version number. If no x.y.z
kernel number exists because a newly released kernel was not yet bumped
upstream to x.y.1 the script failed.

To fix the problem we extend the regex to also search for two-digit
version numbers.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
This regex works for me but I am sure some regex-gurus will come up with
an optimised version so feel free to consider this patch as a RFC ;)

 utils/bump-stable-kernel-versions | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/utils/bump-stable-kernel-versions b/utils/bump-stable-kernel-versions
index b02b854d95..1018a1ebd5 100755
--- a/utils/bump-stable-kernel-versions
+++ b/utils/bump-stable-kernel-versions
@@ -54,7 +54,7 @@ update_linux_hash() {
             # Line contained a hash entry: Search for newer versions.
             release_version=$(echo "${old_version}" | cut -f 1-2 -d .) # e.g.: 6.8 instead of 6.8.9
             # e.g.: 19b31956d229b5b9ca5671fa1c74320179682a3d8d00fc86794114b21da86039  linux-6.8.12.tar.xz
-            new_hash_entry=$(grep "^[0-9a-f]\+ \+linux-${release_version//./\\.}\.[0-9]\+\.tar\.xz$" "${hash_list}" | sort -V --key '2' | tail -1)
+            new_hash_entry=$(grep "^[0-9a-f]\+ \+linux-${release_version//./\\.}\.[0-9]\+\.tar\.xz$\|^[0-9a-f]\+ \+linux-${release_version//./\\.}\.\+\tar\.xz$" "${hash_list}" | sort -V --key '2' | tail -1)
             new_hash=$(echo "${new_hash_entry}" | cut -f 1 -d ' ')
             new_version=$(echo "${new_hash_entry}" | cut -f 3 -d ' ' | sed -rn 's|linux-(.+)\.tar\.xz|\1|p')
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
