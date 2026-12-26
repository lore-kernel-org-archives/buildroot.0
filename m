Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6576606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LFtsAnVv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BAmnDH6b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 937468089E;
	Sat, 26 Dec 2026 15:47:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id verJup4FIUiM; Sat, 26 Dec 2026 15:47:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9FA0780C7E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300053;
	b=bSEIL5eHXnP+JqLfvicrTmh/RbPeIKYWbBUIs+GU+zEuVyPuWzDCSWvYrLBVtSl31mLJ
	 sMJF5sJrwbGyMaqDYblfOKxahX3VKsSIGgjgk+ssQijV+6WW2fAetK97xazhPCmFOrvUn
	 dZwY7ZSv+wkdde772JLKycdAunELJbf55iUh2A2OSXITSFlNqB9tbQShroQWquXl46331
	 2aMskAZMFMn6B0pULg8/Z0z8Ci0+NcL254xABWkPFBfFFIY5iN85djd5zcDAGbaCUmxpt
	 rRIrCLhx68paBOG9FObOsC8P2ZiRH8huqjQpLqFg2fdsQO3EqZit+Cu1/Yiwcim35eQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300053;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=F7z8kC/fhu1wXdUcLu718wKBpRM2gH2eu56sEbP0uaY=;
	b=sGLatb9MqFl18IV7p4jQ2dD3Bloxq9o00ehm8p/gzKQecrmYR5WCY9oFUUlJyMFeYome
	 P5PsXXbNSuNmjO2MVkEcfqLdY4VI7sCciYS4apVrmr7fNuS5OI1mH0FSs5fk3yuW2sJV4
	 yPO4wRNasFsm2Dj19xMI2OHhTNeNevPPO35Co9T2IQj93ybkwfPk4d7LD2jncSwyDbhZX
	 EBX2m/rW17Zxz+uYZhXjWYn1bCxlQEGZL2n5WnqR7NURF6tIDVELjWiOtH5YVKB3eP6jr
	 MVeQiTnzEPGHtJWurUbvE3ydXUmh1EfRm11AY3YV+Gb36Eza1EADRv3MG6EaKpvAGhw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300053;
	bh=F7z8kC/fhu1wXdUcLu718wKBpRM2gH2eu56sEbP0uaY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LFtsAnVvSfjKTXNPFcuNuWr2cJEDGae/UZsFlY5/IgLa983iH+FRnNDUXiBmkFRov
	 pw0oxYRjQRB355xSoQNPl6Q7h7WDZK2BjLWCVwr7XnUXbtplSp+PDwboUTatEk2g7k
	 CJ8Qw6KKmRXvpufTJXZVZRTvHcZl9h/qq7N9QNc5MEhyQEXdw10ezPmYjOp6ochZpq
	 7mn8Mh5VmTPyVyZXNFSpbSa1yM2slfe28QBh/tjq74ODdwSi1mteNR+72RxzpxBAXT
	 NAntuKOtWNlxcSZlHD08yGEku9FYhzRQJghEYJqHw3+TvULSH+u1z9EYOY8eucW8g+
	 rGPR0tJbOHV7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9FA0780C7E;
	Sat, 26 Dec 2026 15:47:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 107A422B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EB299406DB
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dzLfUnVT3Zn1 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:47:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0297E40659
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=BAmnDH6b
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0297E40659
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:29 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTzUx8Dcuct6mhTzVxIaEm; Sat, 26 Dec 2026 16:47:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300049; bh=wEp6esSIHRlHQaDFtj3q1mv8TO/AAnQXAuEi/LDm5KU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=BAmnDH6bcFjyyh/jCNhBqviT5USPGdURM95EDMuYkeff68WR1MuXHS/LcLLaBc/B+
 DjAYnUWHaKEeJavbbbnl0rvc9p+o1caaeM/GXvj8MfxAfFNgNVbbVWaxlacLjY8v7s
 7/H4yKvNwtjBXKwwPbMiafHarh2gjSILcfG1rGlHd9AJtrXI8o7AfyV9xlh6Ud78Mo
 Vnudy8gD/WAiZP2eiK2SxwYy7VbE3A2Bg40qJJaR2d80KcCBSWGhHEZ/zTognGpIXe
 jHJUfnq65clM5TDhYQ6F4BLBVxxKQ20QdHsEpf6ISf8d9VbTDCpAv3/aKufUWv8HFK
 Ef4+p1k2M43Ag==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: michael@amarulasolutions.com
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com,
 thomas.petazzoni@bootlin.com
In-Reply-To: <20261225173408.3993363-18-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
 <20261225173408.3993363-18-michael@amarulasolutions.com>
Date: Sat, 26 Dec 2026 16:47:29 +0100
Message-ID: <179830004961.3125045.5414544357379334088@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEg3SwzWpSuhdsN0bqX6thdHw019Lw1+E3fsyJ6/lqr+EW70/Vx7vqdWajbIdujLt1y7ui6FUf+GXekJDzT6Rxhv2t3EsserernmgGaXBOEWRjZhvheJ
 e7XuklVNxudSsbD3C7p3K9LhFtdXI0Xnak16ZZ74Qhmk/EOQ0pBJm8aI9sjiAsjuPlj4Wy+3RGFavcpWERhPqrYkfij3wRHfDsHC3WrjmDf8qcxhVcajlbFj
 OWqfPEb/gxayAG9Dvq4HHV62O9TOvsLnNfV3txgToNDvGcE4LvezmkHfk7mx4c8OtzZNHywkqWb3dMlctiinyHjKHhzk30vdnFeHMg9/EzMpuL0blzEjLnAW
 cvwvGlovu5s2lWXuXCuIocSVh50wQQ==
Subject: Re: [Buildroot] [PATCH 17/22] sstate-cache: normalize package file
 modes in signatures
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

> +    case "${1: -1}" in

This tests the execute bit for others. I changed only aux.sh's mode
in a package directory. The submitted script gave 0644, 0700 and
0750 the same signature, while 0755 gave a different one.

That can reuse an entry after the owner has made the script
executable. If the intent is to follow Git's owner-execute bit,
this change fixes both cases here. 0644 and 0664 still match, and
0700 and 0750 now match 0755. I ran the unit suite with the extra
checks below. OverlayFS was skipped in the CI container.

--- a/support/scripts/compute-hash.sh
+++ b/support/scripts/compute-hash.sh
@@ -159,8 +159,8 @@
 }
 
 normalized_mode() {
-    case "${1: -1}" in
-        1|3|5|7) printf '755\n' ;;
+    case "$(( (8#$1 >> 6) & 1 ))" in
+        1) printf '755\n' ;;
         *) printf '644\n' ;;
     esac
 }
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -378,6 +378,12 @@
     h_new=$(run_ext_hash "$tree_a" "$tmp/out-mode2")
     assert_eq "$h_mode1" "$h_new" \
         "non-executable permission spread must not affect hash"
+    chmod 750 "$tree_a/package/demo/aux.sh"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-mode3")
+    assert_eq "$h_a" "$h_new" "owner-executable mode must match 755"
+    chmod 700 "$tree_a/package/demo/aux.sh"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-mode4")
+    assert_eq "$h_a" "$h_new" "private executable must match 755"
     chmod 755 "$tree_a/package/demo/aux.sh"
 
     mkdir "$tree_a/package/demo/new-empty-dir"

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
