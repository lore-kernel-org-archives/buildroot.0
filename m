Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B83606A321
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lsDh/jBP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jpS9eVqW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BD73640AA9;
	Sat, 26 Dec 2026 14:07:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7R4e6p4JKIlX; Sat, 26 Dec 2026 14:07:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F1CC840A16
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294045;
	b=CSmNEIL1ntk2qIgglxDvx4YHCCuz49/E9m3k36vYpUdsYdWj110XaKlVkpIyfczqDWG0
	 G3MrPYoimx0uy85kmYYxaeX5njBbwKk/FLE9Aw0fPnBB3Br9a3GHhM3DS0OmuKd8jQ1+4
	 X4vtLQHS7dEiEVUBp6yN+I2qmXNVqZU3M2/ZnC/3yjZi8srry3o3re9RT8dLJxjXz5DdS
	 AsU3QJF1uLLZqHopuolqInmSAZP5Ct4fp6aKVU9QaqlLIp+7RE7FkoPMd+VYNnSYNQseO
	 FmSEtCs0lvQQKKgR1ZIb4ujHyZ6W1ssfiFup429RAUPfPBqMpaYXC7kxKdAXysQ33ew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+E4kzjDRUR7o55LSr/eXtgFgbCCze1npkfsTmMWwoWQ=;
	b=RAWcRQ5sNSvPTUD35qZMgVfMyXRwHD8OoXz8rBpRgWK8bw+FSmihzDz2Ov6WEze+HalI
	 lVy4N3b8Q0pGnpEeHx/xFPIIeqjfysTpTdMJXyHp3sTR08+pKKvidwcDaBA/jVEkD3gC8
	 VrWXk2eGxopJ38tZX1uYR45OA7pl6SLW6mNSs2bNYH6f3Y6tPSO/h827G/Xg6Vvw4M5lg
	 jc0KlSBPjHfTYJpE+rplCPz9C7cN+RHzJxTjv8z1WGYjDGpFu3vblwYkJ4fICs2zTOIDG
	 PiMIV3M0IYgqlksKhChQkw1aCcx5e11abhzQmvIGKV8wAhNw1l5AkiOooU8JNZy5iWw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294045;
	bh=+E4kzjDRUR7o55LSr/eXtgFgbCCze1npkfsTmMWwoWQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lsDh/jBPchb0VZX3eY97SCXhbanX+FAfmKNQXjaMHUPJVLNE1Xuze47ZiQ3zQvy15
	 j9Ml8Ws8g14qJ50V5EmtNlX6Xx4hY5HgiXEC1eJ+tnJw9L1PHImXwsTa4uWmb26wql
	 STKnPvna7ABW+45Nx8vZNZjp7FattPjtH4ISe+cuCFt6Ag06WJ0sngz9S2dOO2T7TY
	 DiLVGimFiaMidzdaMWORmJ7V0jnzvxEOHCrwS9/IQ9ybCl8inlh5RW5UAnybA2dbNm
	 VR5/+WfKSyYaUTYyk6fhPJ/+lqpQBKZqY50WRVzSXNWkQu4aQCzJhQlRHDzpUDMQWu
	 GvrZmU78dHqhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F1CC840A16;
	Sat, 26 Dec 2026 14:07:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4ED0D1A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4C9C18074B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ZsPgj8hmKxa for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:07:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6436380C80
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jpS9eVqW
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6436380C80
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:20 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSQYx7X9Gct6mhSQZxIJgz; Sat, 26 Dec 2026 15:07:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294040; bh=zt3yZnEQML+4VsHvmcJfVpYGO0MG9aVnziY6IKMIqUU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jpS9eVqWEzaIm1chSFgnRy+MhdxVcL4agIi2IBC3kTFrb5l5kp+NbRF75BcO2ggFt
 D5uO9K6xKysD5BIe+zRZuAJaU5lEHW/JZe4eyJFoNXO0vlMODjVH46nVukF1iZ8pVP
 SYItXMnT0/mOGBAiGWc/ygAYIm/BYRFDmVKBv8+Y9z2Zvs83o0eAoLT2Y6hu4G9Ebx
 9ZUvmi1bfJn4xeFLcX+/J+o8rY4DBspHxYIw5YWUaRuofvgWPM9VpHP534I4Xv3Xba
 IZFDxp7u8bUjBYDPzGzqwABMJ9WojsMdh7xVKtXb5n5BKxer+5OWlqNJPJ7KzeTS67
 GWfuFbHS9SNwQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, brock@cottonwoodcomputer.com
In-Reply-To: <20261029111100.563775-1-yegorslists@googlemail.com>
References: <20261029111100.563775-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 15:07:19 +0100
Message-ID: <179829403997.3112765.5181915917973917988@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHCricgZnsZjZ3vqpQCxJx9qkFxrL1DeESefimdTRkqE3dRZLfbajvFBKww7S1505Aff7MHoPH5AQ/9RhhuyQESkiIfHKLKHMMZh/kPASBS81iJIn33j
 gP32rotjvL+hF1Vfm3dEB3id8X5x4vyEe4CjfKlGj6wFj8FoUsXCKXGD4DgWfxgYHpXv0/fhmwQ+FJCmBZlizlE09fKbq4aNFV7QX+JvcMOhsCn3H2sooeKu
 Z6ETjZKCpi5XGmm9l9ckKKoXa9UEIxjJh4KKVHc/YdiYlN16m4jxbN7VugAya4ji4HtsE1c3P3i9wRFasr6IwQ==
Subject: Re: [Buildroot] [PATCH] package/pdmenu: remove package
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

Hi Yegor,

> +config BR2_PACKAGE_PDMENU

An existing configuration with pdmenu as the only removed package now
trips the legacy check. I found no remaining in-tree selector and the
DEVELOPERS entry and patch exceptions are gone. I'd put the entry under
2027.02. Do we have a replacement to suggest to people using pdmenu as
their login shell?

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
