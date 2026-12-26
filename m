Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA4C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Vk+ZSPXf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KBBmCYs6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3A0AC80C46;
	Sat, 26 Dec 2026 20:07:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9aNIJq4QBoMU; Sat, 26 Dec 2026 20:07:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6D15080C36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315657;
	b=HjnqvXUfaKoJa+AHsB6wqhFhc5Eba/wwOoxyL6zsXZZr7YNgb5VPFp/MoF7rNfxfoZ0s
	 YaQqcDnre+qs8NP+72nzeivw10tiDyo1bVqVY1H2oyDHQ6k/gFZ1IqHvXkCFuNvRpHnvo
	 Z4HxH6kg52DOIpJ/mmpr8CENe2DmK/6mZCqRF/RzGHiKPK0wPbgfqDA4W5Vi6RswGLYws
	 BqUmK533Lcm33AlOsXuLYb3wm6BirelFTFzS884HSh9/bmgr7vxpcbgK/GYNJaZdvcLl2
	 gPo6rzKbYWojfUvKGU10+hpVJaEYF0sCb9JRPgbX+3UY9qqLu3dljjmZm0Kj4PXmNKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=XN0MpL44QgblUqbkWAb4CaE3LfkRYTXvs/aSrRwv/vg=;
	b=eNyJywu/zi1tcJrruEIZskccm94xpzAYown9VbH324B6+7A/9/xgsefkENqISuZJOzr3
	 JwrolS8gc8VdwgP4hw1Xivc53JuetFNo4yQ8S9zI9Xk1upMJk9i9HAjJeSTp2uz1RX9lr
	 dDjrodBdv5LwnSDdc3Zv+Vpok7pMZdSIadkURsiD7V81gCD0ALP/5MhBLLzGa9vXIM/s1
	 7hPvpdC6/Sy+i0h4qxIwuy2fORhcSN7ZWz4JlFxOfn95Xju4Qf4t2Eo2X0Z8+cLaD5qfL
	 8bjUNK132QHrBPeLKzr43nI+QiC4qLq+AAmMDpRrFMFDN+oIFq8bYFCiqwSS294zZcQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315657;
	bh=XN0MpL44QgblUqbkWAb4CaE3LfkRYTXvs/aSrRwv/vg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vk+ZSPXfcquTufaP2L52toZMq9ejjVBn8ae4Q6IpaESxfGILh7ltifvzR6et8/T/Z
	 rO/I1CKTMDsGSUwVh7p1NcuS4sYpAiEVZOMuPuEd7znejp5BKIcNRqS9YEyp0zByOl
	 mj2N/KsvmutSvdrLaNl8ge7felpk3ke/NL1bilnI7VtgVe1PcuwT5tYHSDgXtlIlrO
	 mKYQWK7CKy2bW9W4QzhZZAB6uYIvoPn6qS2vAK4zFI8l95QCK/LUnsJpx81fBBc6WT
	 JD2Bn5hxlpGB9tKQ3uBXt0aMO9ENMFidPFcIIJb65o6NOHCd+15QnnSsbOZ32duBg8
	 l4GGHdsMkos1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D15080C36;
	Sat, 26 Dec 2026 20:07:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 11866D1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 02DBF40087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZYsPo73BIomx for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:07:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 15F5940082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=KBBmCYs6
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 15F5940082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:33 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY38xHzV1bYILhY3Bxi1CE; Sat, 26 Dec 2026 21:07:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315653; bh=UwERmgx5QAXsdKI+Sy6SVLilNmZR9EO9yl48lK5pBlQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=KBBmCYs6DpKKD8cPqxseyAvWc5+6ldGOOTqMuFhOeR6ftua16n42p6Cgo+kfEkXZu
 7eAzj6PxzfjiAVa7qdnD49JSHyTKm1o6MsYKVXQBIg0ChvUwU9gVAQhICZHma4ehws
 8e9AVGfsMXv18VVBIlNm1NLRWR2iSs79TKXsgltFg7Pn3r9AhqLeUX88LbE1azyTBy
 2l6ImFLdENwlehc6zcjhLkoi+GZFyrodplf9nuGIjWLsqiJH7RWkzIpV5uvPTZtUv5
 qjyaEqmdw1gpGePNciPxKsEWe54jnmugkCjUUn40pYyr7NFAN1FgxJdBR0pv5GtVtb
 lQymlwxy4iPIg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261127112507.2594905-4-adam.duskett@amarulasolutions.com>
References: <20261127112507.2594905-1-adam.duskett@amarulasolutions.com>
 <20261127112507.2594905-4-adam.duskett@amarulasolutions.com>
Message-ID: <179831565367.1338684.17809467702262176482@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:07:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKH/5QCcBGsoRgD2Fa8UBYAjNtbjx8QJ+dnKOR2SqzUY6DGjrvl65DQyt4R2jVxBkWMpX1sG3G0SSeomfQJabHHPHVfutZvGXDW1dzA0wGTHubqeMBka
 w/TAGoqU9QAKHt4e1OZDU8GkN+ydB84eimxkAuxJpBUXjHp8/tv1MlfSbH/RY6AzJTzbTNBm7bSpmysxs3jgoRzngy2gtuWM+QoaR9lK3MKcE/ogfQg1saOo
 lRsWgW2+2o6oLeUbtpog+No4ovYB2ZHyDgmfEt0o4K+5upM9RZtB+eluqR1rjRnR
Subject: Re: [Buildroot] [PATCH v2 4/6] package/flutter-pi: bump to version
 edda7f9a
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Adam,

> - add DRM fd support

I tried the new --drm-fd case from src/flutter-pi.c in a small C
harness. It accepts 3junk as fd 3 because atoi() stops at the first
non-digit. It also rejects 0, which can be a valid inherited descriptor.

Could you flag this upstream? The neighbouring --pixel-ratio parser
already checks the end pointer. Here strtol() with a complete conversion
and a range check of 0 through INT_MAX would avoid both cases. I only
exercised argument parsing.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
