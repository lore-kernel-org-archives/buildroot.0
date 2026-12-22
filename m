Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC98606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nzciugft;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=apy/t8Yq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2694B60AB9;
	Tue, 22 Dec 2026 18:38:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kzeTUUUmXqkq; Tue, 22 Dec 2026 18:38:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 59A0060AD4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964714;
	b=gthoUSriyXtjCIkQN/ntnX4imxNFsIYmxd1ZsGLAc+kb2cYFcL7OdTboJPINYJNpTBo2
	 5QE+89w/vP+u7jscKg+vtpEbAKQzXmiwpOdDAAo7fm8GY+U5BbrW8d0DmIXWLx9u5i6AV
	 zR7OBc5DxmsphFt7Z98P3Wi72rKtMUKv2g6dVQ6AFanJ8N4b9N+pa+sncOk7iqUdtyPgE
	 y7OmfWYal2kzv654d6/8CP0rOIchFTQGdlYnubUd0JHk9ZnJX2TK81wR2z8Aibz+64vvp
	 1GEvy4H5laDgiH6ak0GNPpgBoO5mN6H25VmKsUG58K6+uAjwt0/NZ6TQ/ARGyQ57ptw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964714;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=c6gJPU9QRHk3hK8n6NVi0CrAdejUOx72gGEvIzVOCTY=;
	b=kkHHubxB5jgwA0a5jU9xqh0q5pcht4c8+kbZd4+PiOALUxdGy3RJosWzSy5HcUUFTXlO
	 QuL3QN5wXpH90fMRPHIvG/m9dB245xgKQoSfRJvWSCGGd4AoIJet//DVSEtp2AJZF54vW
	 6NrZ2OeCo1CugcrJuuWHfHi0RAaIVxWNaUvrzOH7VoF8+TON3u/ruRNCBWVTCgTWb0wTk
	 Y9hUJyFhwmsgDiU5k1Sn374ihJqChn3P5UtZuCzWNylNsgweDwo2bAXEh1+0KmiN4xtNZ
	 M7kxVKz05wAEW2bqiFY9uW7kEkuWwGebHl2Aql7tPCHFXdV9XRqIZ+bm9SNj3R8Vamw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964714;
	bh=c6gJPU9QRHk3hK8n6NVi0CrAdejUOx72gGEvIzVOCTY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nzciugftwkdoAqEHVHGrbCckWWkYnN9azSx6ToFVJu6CxRZ0srGQN+GfyXmetutH7
	 LfFU05vNj5y/OIJTXQGZEgB7Oni2vd2WizJ4kchTk25FWiJyuYbg+s1btvMqQFh2vI
	 gGeJfkHC0/Uhi4oL7iNoN7GRPIkpNYmoWM09lVO0NHRaKFEfMgK2pn0953d3bCvsNm
	 L7f4A0gC5rNSmyWjCF7K4b3o3ifEq7HHm3p5+VZozQsF7CXwlYLlDqrXhXNa91QX92
	 AtZ2zWtM9dfsIRWLbF4hJ/1KMHtoVpFddAJkRjjgu4F91rK2oURypuGoS/bDCB7LRH
	 +0KlcZLMAi96w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 59A0060AD4;
	Tue, 22 Dec 2026 18:38:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D24AE352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C418040430
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p6aGWidin22e for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B545B40402
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=apy/t8Yq
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B545B40402
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:26 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4kixAVVo83fQg4kixTWws; Tue, 22 Dec 2026 19:38:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964704; bh=TAosSrCiuAifBbU0qS9rK83g5fjFs9GK4mZ7gs7rx28=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=apy/t8YqHacVVuw+6mc7tdxYt6xiuBZJFRNCeE2sl0cgZivPzWPRIVrvIAh4IJlQo
 drbtRvgcnv77EtzwJ9UTFI2rumyv0UJvmDwUoHsK8swOEeyTWdfHMNIhaP2BfKZ3Fl
 1YROKOrTTX7pOQ7lDF0L92kDg10BqyfuNvMIZBVV2+VNepsooIjHJWbRDQUiO6VUmN
 uvsq82zDvX6mr+Q1CHeRQDOk700LNZVejdx0UmoEprX/4IOXxXHJVo8Tn/T3GDjiDP
 5DfvOW7Im76147DeSG+DXFi858e7F5acHe73GwtSqFDcWIzymmoBBlBlSUrpEKn9A+
 UxJr38rbUuJAw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: vjardin@free.fr
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:24 +0100
Message-ID: <179796467183.2252777.14371179775626243318@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260208173627.881651-3-vjardin@free.fr>
References: <20260208173627.881651-1-vjardin@free.fr>
 <20260208173627.881651-3-vjardin@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMRmjtkrLpTh7ANOSGeR6M9vFAhf8HcvZ0+4M6E1pNYQgmA40czgq3El7YOUX20lr+xHrrDt6MFy+DdmfqKWXOQAdD6hgMgUYteYYHcAVGLw/gVQ/sEs
 6PS559hTeGlhAfNuFiPrzzvDGFr7KtosDLQR1CkJxX8MdIVveFsrOjvTDSS9378qdNZFdduS34PeHv5HYp2Mxecn63kPMrj7J8y4uXFOZHpTj2TsaVncq+7B
 fpcwrBcUrrHCW0GZZgW/zA==
Subject: Re: [Buildroot] [PATCH v2 2/2] package/rpmsg-echo-test: new package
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vincent,

> +	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_4_11 # linux/rpmsg.h

I checked the echo example and it does include linux/rpmsg.h. With the
menu and DEVELOPERS entries rebased locally, I built this on ARMv7 glibc
and verified /usr/bin/echo_test was installed.

> +RPMSG_ECHO_TEST_DL_SUBDIR = openamp-system-reference

As mentioned on 1/2, please give both packages the same _SOURCE filename
so the second package can reuse the archive. I checked that both
downloads have the same SHA-256.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
