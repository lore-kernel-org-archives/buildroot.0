Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC607606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bWvPd9dQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=d4g4hdY8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A1C8240BFE;
	Wed, 23 Dec 2026 22:57:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vfQ6VivudNWP; Wed, 23 Dec 2026 22:57:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9E68140C25
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066665;
	b=G00mbw3Etlx3O1g3Zk0wsZhIdnfrUhnfzsCnLYxhcqfwhfpdc7RHz1mipKFlWHSHXnJV
	 OG/t1+c48/uwjqXAmTjtNMLCmLWgIcR1vvJK+mFonFhNbc0423btBvoUrEcItbWf81QYh
	 XXnBQOaL1cEVcJHFhTts5SEua0jSLOBxBor+ao838i5S2hGRjmtkVcEY4OehuruoFUBsR
	 OciJ75yXbAqXS/RCs+rBY+aS5iN7hc88WW/i8bAP6fzDB9vUPJ+7PpL070n8l9yV2LxsP
	 2nhriplLpveAAc577LnWMaRzJpXO/krqM7XHrIF2QbrzKoaiDdH0vIg2CID7u3LQXAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066665;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=QZpXbuVWAEeaQJn16GkMTB7YHMy+hCG3n8f3Que1y6o=;
	b=tCEiaptvQqWaxG7mcLlvbqYqEz03ExmYqJ1+UmA8/ni784c3KsRjqGPRsFb+3Dj99pvL
	 22eu/b/FwK0lGIN7EqvtzATWP9GEAoA8T8B+bQArY0kQtwYuL1qEPdSm+Re49jY4HQ4vc
	 ESD4+wWM5G7/u9YslOJQO6vjXbitybWXXv4jOyiIdbgI2RPe4Ix9+HdgpL+0nSjrNegYM
	 QU0OY9zNdCFplWEQl1DOSf8+p2r8Q1a7KafdIYyfWF5zt3rGaYypi9cclYAsdDdboMKzq
	 dDLIWdwnGrtYjF9LnbOL+tRQy5UItZ8dmzjjOXf+WGsKcANH41g0jBeZqBU12g3HQVA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066665;
	bh=QZpXbuVWAEeaQJn16GkMTB7YHMy+hCG3n8f3Que1y6o=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bWvPd9dQgD1YxHPbKguycZnMGEyzPJCYG9ccPRl83Z1T0EQzAph+le7+HE9Ztuqg6
	 fEo1HMu8pwRk7V237GeffprsJs+hakmeaj0rHcA6eS++k0OvswL5YrFSlCpUwgwD8g
	 BTb4ijfFS48tjhE31FZrbuwGMDzwYkqL0swSpno2wxFY1e0dPIBbdpSaG9iAqlegRB
	 KgK2b+YplmL8cca1T0VsYKLZdEwHJpgiVh7B1q8jdCAHDHk+EPjI9v4Y5WAOkT5x5V
	 Z8tXBaPIY4UihRTkMsRT35U1T9yCBIX0KBPGRdW0J8chPPpgnmjhCya62ssz+98oZ9
	 jMl3zWcv48w0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E68140C25;
	Wed, 23 Dec 2026 22:57:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 93C1D3F9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8F36D80E0F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nE4mmAIXsTuv for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:57:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BD91680E86
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=d4g4hdY8
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BD91680E86
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:40 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVH8xShaXFSE1gVHAxPwXT; Wed, 23 Dec 2026 23:57:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066660; bh=BanYnIcf790p0F84lYccNtG0oTsF7ctM9Tn8/4ePEcU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=d4g4hdY8qfL+AspCzMvUPTf/7TQwFcPzviaP/RWm/iyqlf7IqSHYnPUDa6+8CGgYl
 +C9lcplynxc52vwx8y/OMWT0/AR0sXbOuoGvrZyznpACXX/Wnz8+hh68wXcNiAduj9
 uu0uBoha48PDn4vpQH7ODS6lLqV1/XwZlSYYn9Mnmrg6YWc1PdrZ88BRm26ActkdZZ
 nDcZd0ZKbitmPSc/P7jHno2iqllD15yiN/eSwZ3noLUzcxQr0zOyrfU9mKc8xjhpjU
 ilHrqS6+rNm3UA1IdEcVKuMP2XwheVntEcwBSNRr5ZXnB6+W3EAnRezxSZrTR3cZLD
 XsMA4mtsgtRpw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <0d57096398e70de59055d9f6186d69e71b543915.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <0d57096398e70de59055d9f6186d69e71b543915.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806666037.962175.4283494577187139128@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:57:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKd4upnqPj1x8XRDBvXbFVZo/anfrX0nxOaATVVye51DHTfsP4iW2HpixYqRsOdqrDQ2xEQ0TY723IZlDU/UbwKH/HzDyLwinchXvZ+urGBw3TLjJYbL
 AUzDZB7lklM1mbzNMLTxLQW+E85A4VV+iCI/r3cfBkYEn+iH/kgRoKyvuFT9XrI+pGoot6ufaHzt6Vb8XHxDf0XaNJOiyXKcAZTGf4veAM0S5O8gZ+HIkqmq
 frCpxyTgktTlUZQ+kZzYHRtZ7wrERLwjYqn5J9AplPs=
Subject: Re: [Buildroot] [PATCH 22/29 v2] package/boost: explain how to
 maintain the list of libraries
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

Hi Yann,

> +#  - make boost-direclean
> +#  - make boost-configure
> +# Buildrrot will then report any disrepancy: either libraries in this list
> +# but no longer present in the newer Boost version, or libraries missing in

The target is boost-dirclean. Please also fix 'Buildrrot', 'disrepancy'
and 'nwewer'. The configure check passed on a clean build but failed on
boost-reconfigure, as described in my reply to the hook patch.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
