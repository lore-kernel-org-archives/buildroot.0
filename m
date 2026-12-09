Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40317606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 06:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L6D5+AA9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Qd+jOIml
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 123E0608AB;
	Wed,  9 Dec 2026 06:43:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 70ro1GpIcVY3; Wed,  9 Dec 2026 06:43:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4060D6069B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796798634;
	b=ibfMoWqAh0gj44CAVQlYPCsbbYdJWocAHb2prgRKXFi3XEzgBqLPwWudOzoN3xk4TrfY
	 HYe5KR0rmRFmWKys2zekshhgNoviE1RH1uO4147OZFhIUzAlIssONfMyHq5sNXbv6aM3c
	 Ncc+ClR0SbeYsgESY3ah49NEvrqxTmIJqyE+i3zrievCz9G/tvmDqtb2q57YfNYbyV35w
	 Zu7u3jPl6ExkUwJ0QmtxjN+E0qZjyopmUxYGm4/OH9Yo+hBrkdRIaSjzDiXgT7ZxbnG2I
	 G02iInY+79rd6CoZ10YLhabfbV6qVNdBbKmPvIMwSTHc34OVQt4G8wCmP1LYUSi2Ocw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796798634;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=gkT9DaAOKLUNaB8Bcs8zgfTLmb2ZJtwknYLh07n5h9c=;
	b=sFRW5KrYcj1miYV58vZT8GqbVBNwuLwDM6O6zeE6tz1pzJy3TTaD6LjXn5NXlUrcP9XA
	 DlSlMCgnHzQN6dI5od9aSXNj7vVQIJdOmgkmeR48zKiTSzX9QOl3kb6sN7K2tfWAC7B8W
	 7VakMycnUWFOh/MiwHCu6zEETDfnCXswj5rrvu4YZraXnPlIe779tEg0Lrj+6lx4QuFVX
	 CElDN1YkFy5inv+4jaQzg6zymZkQkgxVnIlz5Lhj6m39z+nSqr9ZByKWixlxm2tS914w5
	 L7rzW3g1JzUvLaMbYDeFgpxdUqQeUYC9keoSASq2y4+HNsAZUUaI2iKdieBjoB/mBJg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796798634;
	bh=gkT9DaAOKLUNaB8Bcs8zgfTLmb2ZJtwknYLh07n5h9c=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=L6D5+AA9JOX0mNgJwAa1EmCs3YAzFxY1ODJqKitigjlYi9FgwzvO2Qik/uTiB9fsm
	 M2VYVROTM81C2J6QgRHIS2jzcNhAnfkxy43bAz1xZYFJiH95Bs2b8cqV2IKLMilDz/
	 2hUN41AvK7SJB5/FJ6QUDT5WftAY51rg9TrZtS716pEc6np/VAYA62khRRcouYF1I3
	 kGXQ3MRx3Oh7Qot8pgaddnGcFb3H1uIviTMWOWhH8YJqENz2QfF1fxx+8C7j3GFhsQ
	 h5UcPxAkdb1sx8smMx71K+CvZPuyfDpjE1D7o8W/A1Dvg+MAZ5jSHHVMDux2bYK23I
	 y0QoCOgVa7pyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4060D6069B;
	Wed,  9 Dec 2026 06:43:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D5851BF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:43:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 42D5280C7B
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:43:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tGA0plvR-T9H for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 06:43:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9F6CE80C75
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=Qd+jOIml
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9F6CE80C75
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796798629;
 bh=s5U2epejEX1/QRrIS68elDI4mYpc5HhBzUF+zLEbAYc=;
 h=From:To:Subject:Date:From;
 b=Qd+jOImlfb4LjVn+HRWM2TKuONqcI/OaFRHVfhmXR1ZLc6+wBZ9BkibvrJml8YL9+
 q/Mpo3HwxIYfEAX78rlIzOqqAMpSLCIT++pn298GRwloRk5ZR+2HBeJCoJ+nfRCP4E
 UlsPJvIu9i03/mv4tktRsUI1iRXlUtK0W8ct5pQZANRQP90Pzy+liSH50CS5ynhRix
 EVn6e0VXFblzH9WwetL5rum54+9hyiYNksurGonSoSLWcCnGLtHB0j/dZd2oj7RXov
 gkwbtAadGSzn/BBThJ3i7Zrg/k2OUpuMFqO140NDqIqbba58/WvUMYDyAEIjjDH6bl
 A1V8CjpC+4ErA==
X-KAS-Sym: v3:f51bdf72230551df:CKdKPk+MRhofm102B9PBN/o6GFG/B8/mRZuXBYP+vtxsx
 tXwM2153I3SqRspQ/WerfwIh9pPwQ9k1xt9oULiLHU0f+P350HZcJCzpYk2s8ZDd4DV44S2Ukd3
 mE1OyMR4SRyg8EBye0Nxuai7dglCWPgZs8aoRHtRt4PkHPyYwYBW0xt3PlDlJF9Py+uyE5j6rc2
 m6lxYF+1MQe2GFsM/Ni5mnsfqus4voPmKiR93+RuSDHY1d9+3waYNuDu4hotZMjw0uVd/B7DdXw
 wP/lPZPBhV5yBuvPRnkf47nxZq/Ph47vECpzsHH2xEKtgm3l74ZYdVip0UmjwvhvZoaE+STA==:
 UOPoQ+tSPkRFZmLAPmDjh70SkLGWu8l/ejEoqWO1anNbBZEowjqZUJTelLBnb6fKNFGFgWTRprr
 Pnt0TaZjs3wIFCtmzCdZ40U3/2mpIkpVRiwExBVtyVRohIRFuq4UR+rOCLG+1vfVgAFpNz3cBGG
 EEYwo6tyB+IOace9E5w3D0QxwWI5xxOSWTSbiLoZfRfTkbZuFg/Wf+iv2wYZWLviR6g5ix4mhnu
 RwI3WOqMgXyCMuHo9WIGDcwonSgYDriqN0Vwj5OgA5hWOtsO9PORHkqKCEdWsX6YIovBtqM/6DS
 N1fjQcZ95l1u7Bfcz7mH7of+0uVT9Gs7c1iPPSQDqrYmvWixEGAqBb1dC6RqMp59sgmD2Hc/YGt
 qgSEbdyLpNgRr16yc9kf85PHSgxRYERz7dXieXFdQWQpFSR4w+GpO8FjyFzsZZ4KoL3n/Ek+9Ln
 VfZqmgmMEgvXRRE6Lk2QJvf8Plw/0Ilt6aXxvuo9aXdttueYh9reQxYlw9vxKtGSzDh//yG5Xen
 cBIwboWg3+v8nw84OKVor6eoPcI8+skwjUCGSWWOKuChYKDDI+l3OSAovmavm7X9l4AZfVEE0Ks
 CzM=
Received: from fli4l.lan.fli4l (p54a1b917.dip0.t-ipconnect.de [84.161.185.23])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 72CFDA4C5C33
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 07:43:49 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:50258)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xbBP3-000000005Bm-0umP
 for buildroot@buildroot.org; Wed, 09 Dec 2026 07:43:49 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 07:43:49 +0100
Message-ID: <20261209064349.205962-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] DEVELOPERS: add Bernd Kuhls for libsrtp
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 DEVELOPERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index 5361a68b9e..b1495ac737 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -462,6 +462,7 @@ F:	package/libsidplay2/
 F:	package/libsilk/
 F:	package/libsndfile/
 F:	package/libsoundtouch/
+F:	package/libsrtp/
 F:	package/libudev-zero/
 F:	package/libudfread/
 F:	package/libunibreak/
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
