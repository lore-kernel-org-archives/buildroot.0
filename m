Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D83606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 23:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Zes6i24+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WvP0zVvX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03E5980E31;
	Thu, 24 Dec 2026 23:24:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UBf0PmmU8CsX; Thu, 24 Dec 2026 23:24:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 40A4C80DA8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798154659;
	b=NBa3vBhWKMF84n9hlWb1rOv9RvUmKMDP5rfs4vRmIc/muyU0E97CurCfSIkTJB929o7I
	 QMwsm+xOyOLbD4lxhzvAL6L88FAeuJEQygJchg6ORsBFVDHt42AJiqxBZPZP5mBpEkRDa
	 sVUdcpJB3pJa+wkkfhB4XED5HQ5vnJvqYSgDrhEuFO9DuCaaMh5qGsM3Pc1NLIPLLf/rF
	 IdBqcMaWTXk8uykQYb9EtFkH3ZjPKxhxw6xlZyIInd9qbLAyz95teqpwSPrk2qUDdJ1lI
	 XFBxnKCsddu/V3hqRXyBP9krWRQ+wnu0rVCkxsy4mIpT7fzyaaTX4nysvTdWWGGjzLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798154659;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=fLYA8cg6tNN0yekbeUcO4GrfAg+7ae7Vt7k3j7qN+ss=;
	b=IbGgMVzmVypI2AsNMOI4tfyp9faUTp6emFANM8vZXFnRME23Mz+O9VyRzDX8hO7HkRsC
	 UV7H6zHcazW4NYw+h/xr/CWa6zVKKJIBu+2YHtqltZhrsGS+8z8dFmXgyuY4I3FkbCZ+c
	 GVUkvau7LfgkptB6b0uoMzdC6kSI3XsMomHPIoZ2Iu+kLfPz+fMgUPP5Fan7l/powAZbl
	 GFwkezobT0VyjRHC8lXxFGYcePj+EXrHAp+MNT+30d/Gecy84o6qdUgR1dfw+WD9ctmJR
	 UpwhCV0ktZw8sbLF6I9RVHg2DR+/BBpXGupL8pN9RXhrgT9PLBea2Q7YQgScXmaNJcw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798154659;
	bh=fLYA8cg6tNN0yekbeUcO4GrfAg+7ae7Vt7k3j7qN+ss=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zes6i24+6w5/3UJPJfx4RR1JW0WxN7aG2SS6eOYxQbxe1GP1hrOKEV9w0Q+2Y2PJ0
	 5s3AbgurMtCU3e+IL0fgcWv+i39E1w8VZBE90lnW5/3fUcr0j84/9o+2JAhgHtfxQP
	 XdVqPOlWoW9zVLEHsc2pifE540zWivtlhRLTUg6bDvSeHlxWWSaUPwy0DzHB8Yl/dj
	 fr63jVGMper9UMKCxMeC0gBuwQvPA7B8gCxcypFlDZNMEi7N9XFZ1Fm7PnZxqdFLvs
	 g97XjCqXNPyfhQOgoLPO8JQ43ej4pYo7ceE+KpriMWpTUgH0+Bd82t9dOLgKxxeI++
	 7iQrN0YN8rqyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 40A4C80DA8;
	Thu, 24 Dec 2026 23:24:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F2445330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D8046400AF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 36z52-x1BRRt for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 23:24:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org AF1CA40048
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WvP0zVvX
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AF1CA40048
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:11 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gsALx0dWhbYILgsALxbuwX; Fri, 25 Dec 2026 00:24:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798154649; bh=4ExPfSI6DpSgrqQVKp78LwlsSiX8yKfDG7h8dQmK5mw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=WvP0zVvXtiZ4ebWyNvDPUn5pqvmbmAk8AJoNTo6g6bcqEH1EvqviJRGPJbyX6Ithj
 IxNrRVP8h+Mcm0CzlFDsKTPIZOMFDbCq/jcBHWRc0KrFLU07NrRfkHqA3IZmXyQibn
 0DmFPSJm9LXAZCByNthoW2sCTNtXvZorE4pvFduW89auN2pREw3kcu0afzJpO1MM+W
 WPWUbYWSe8C+aXD4ovpidhzXv5m/o7Y4QMUTCFWZTs6svP04yKArGXTQFgrT8hAa16
 V6drr6ZAkF2KHtTMUKBS9vGVPPxKHnCnfFkQB34draCTJ/VL33wfNiVDlU8pieYOpZ
 5KyDypip7V1Xg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Luc BEAUFILS <luc.beaufils@savoirfairelinux.com>
Cc: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 00:24:05 +0100
Message-ID: <179815464567.3095649.11068288683319447483@benettiengineering.com>
In-Reply-To: <179806263795.1821916.11799734612620450830@benettiengineering.com>
References: <20250307153854.2597393-3-luc.beaufils@savoirfairelinux.com>
 <179806263795.1821916.11799734612620450830@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOO5edTK2dtSy+jsBooKF1sepFoRzIjnKbTWXXGoIWrCBLjpx4ljysnrSwR+RmsnO6bHOZ1nv7L6PcfY+sold3n1UYxwl0U3di4grpbsCO9pl1Y3Z42M
 QR3V1uW5qH63l7C+U6t2f9zPfoxetC+6qXQjwfXPGPocGf1SDoFAl8cos+ViOcv1cJiOgiPCBfUWUWE6dfQjEzJNlehWbTopgTDc7YLnZi0ObxZRuctRYWa/
 FDmyO+lEn8LPKD1NTLX1317NH2MldnZDhSN6SqjxPS7NdjV4PkASXKUpIaSngYrA
Subject: Re: [Buildroot] [PATCH v3 2/2] package/imx-cst: add new package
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Luc,

I missed one thing in both patches: new packages need an entry in the
DEVELOPERS file. If you are fine with looking after them, this can be
added when applying, each F: line in its own patch:

    N:	Luc Beaufils <luc.beaufils@savoirfairelinux.com>
    F:	package/byacc/
    F:	package/imx-cst/

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
