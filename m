Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B855606A31D
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 15:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dZmut0cS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4462F8219A;
	Thu, 17 Dec 2026 15:54:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2VK0IJtTOhAV; Thu, 17 Dec 2026 15:54:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5E6CB82154
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797522887;
	b=nXqWdFUMIDfT2q4miP+Qy7OmLFwJ7/QKWs3ALRujWfAy/P10TvrtXMsRdmp92lwi7w3b
	 oHH60Va/zZ4TRNE+2TKN+WjWEaa1aXYn9zZW7jhWRUopcz+dORxGu2ivZLZYLZeklKPfG
	 IHEZF1C6U6xiKqhn9+r9s+MISDaT4u+ffAxuhtMe5HB3EiuaVNEW9DnL4qeGgP4cq9FK/
	 JsZRmTVjA2UUMI5PW9REyv7w8SznkaeX3tigekBkbmuFb7GySQt8eQU8gaWypVETpWBBL
	 ts/XqjW7k6YM/nO2ieIV9JRP0CqdkpI9tllQeuPXEI28qOil6UcR9KYobH1NarCVVhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797522887;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pIufyXHPVmCzoY0kTfB9dVjdgdzfLxTV1lkRaKZqQ4w=;
	b=kOq8prjrEl8VEmCkvXH1xS9+vNGwm+Tj7UiGtnPdwSQ+7o0AZuRMTnY+6vu7SYGxSqLz
	 oqz2AhbNCvE0FUEw/7af77ld/qdOqKNXVDAPbwNiHe7lxL7upUQ1EhOUVuhCgZ5HcKa4x
	 pxIonQive4sqC/nNOG4ryB6iQSAk71JfhdXgQShmzSl3tmgfbTJpCg4stG76ZQJI03Y9i
	 Sbn7aMc2DZrhzkFEVhPaiAlHllRDbkb481B4km8hLERkQQm7iMmGPkDGkWArgpy789NL+
	 OlvpV831gbaIgMnIDh0dhD2Aherz57C5hwUsug8Kyj+GW1am99zJLOGUCZg7oBk4LRg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797522887;
	bh=pIufyXHPVmCzoY0kTfB9dVjdgdzfLxTV1lkRaKZqQ4w=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=dZmut0cS93t9AI5lS9xJCqoIqQmPolHBlfdsNIqj1BhtjLxcnpuLqsh2d/gxV0elz
	 LSarjfl1L7nGZR5V6+Xy+4utPwSu5ii9pwJW8wdR0TsLvb/TD1/xaMd5santtSAJfn
	 PraTR77A5I+dwty99U7dMhFSdNtFkuV2qZ9EO2YFquV6XHnlW+ukGXoHVfJ3cb4hDf
	 H6cchEhubcCvNi5EoLvEyK1m40+kxMx8A/AwP7grhjlNys1yMhGbX5Seg1VwWQhtD1
	 ILL0FvpObRdLeneVDueHNf01YTvy5YUhGjjrngQoc4AfrUhE9ETY5uMxHIwp4oLX2+
	 TdTO4llNXrPig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5E6CB82154;
	Thu, 17 Dec 2026 15:54:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1EA49D3
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 15:54:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 108B982154
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 15:54:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 73WQbHVmRJ5C for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 15:54:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 307118214E
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=ehristev@kernel.org; receiver=<UNKNOWN> 
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 307118214E
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 15:54:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A8928414BE;
 Thu, 17 Dec 2026 15:54:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8651F000D9;
 Thu, 17 Dec 2026 15:54:39 +0000 (UTC)
Message-ID: <23a1fd3c-f176-46e3-a6f7-1e10ccffaa41@kernel.org>
Date: Thu, 17 Dec 2026 17:54:29 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: buildroot@buildroot.org
References: <20261103-b4-wpa-supp-driver-v1-1-3a9ba4cfc5ea@kernel.org>
Content-Language: en-US
In-Reply-To: <20261103-b4-wpa-supp-driver-v1-1-3a9ba4cfc5ea@kernel.org>
Subject: Re: [Buildroot] [PATCH] package/wpa_supplicant: add wpa-driver
 support in ifupdown.sh
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Eugen Hristev via buildroot <buildroot@buildroot.org>
Reply-To: Eugen Hristev <ehristev@kernel.org>
Cc: Sergey Matyukevich <geomatsi@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/3/26 22:14, Eugen Hristev wrote:
> For configuration files like :
> 
> auto intf
> 	wpa-conf /etc/wpa_supplicant.conf
> 	wpa-driver macsec_linux
> 
> the -D option that selects the wpa_supplicant driver is ignored
> by the ifupdown script.
> 
> Implement the possibility to have the wpa_supplicant driver selected
> by the script.
> 
> `wpa-driver` is documented in README.Debian, which is the original
> source for the ifupdown.sh in Buildroot :
> [ eed183e67e02 ("package/wpa_supplicant: adding ifupdown support") ]
> 
> Snippet from the README:
> 
> Choosing driver backend
> =======================
> 
> Set the driver type in the interfaces(5) stanza for your device with the
> 'wpa-driver' option. For example:
> 
> iface eth0 inet dhcp
>         wpa-driver wext
>         . . . . . more options
> 
> If no wpa-driver configuration is supplied, the wext backend is used.
> 
> Assisted-by: Github Copilot
> Signed-off-by: Eugen Hristev <ehristev@kernel.org>
> ---
>  package/wpa_supplicant/ifupdown.sh | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/package/wpa_supplicant/ifupdown.sh b/package/wpa_supplicant/ifupdown.sh
> index 569344b683d7..21b29188bc70 100755
> --- a/package/wpa_supplicant/ifupdown.sh
> +++ b/package/wpa_supplicant/ifupdown.sh
> @@ -24,6 +24,10 @@ do_start () {
>  		exit 1
>  	fi
>  	WPA_SUP_CONF="-c $IF_WPA_CONF"
> +
> +	if [ -n "$IF_WPA_DRIVER" ]; then
> +		WPA_SUP_CONF="$WPA_SUP_CONF -D $IF_WPA_DRIVER"
> +	fi
>  }
>  
>  case "$MODE" in
> 
> ---
> base-commit: f03de2f6565bee2d53442d1a5358ec0fc400cf38
> change-id: 20261103-b4-wpa-supp-driver-91103fad8ca6
> 
> Best regards,
> --  
> Eugen Hristev <ehristev@kernel.org>
> 


Hi,

Anything missing for this to be merged ?

Thanks
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
