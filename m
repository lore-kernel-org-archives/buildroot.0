Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A41606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q8fySlp8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ULH2IBbN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 602CE60617;
	Sat, 26 Dec 2026 15:47:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qD5sUX8SXMLN; Sat, 26 Dec 2026 15:47:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8983860628
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300031;
	b=SYzFf2JTDnzpAaV24KUCTPCNMt88rl55jBRU3BjMCCpTCZfSeOPlQZy5ogOe1SVG3alw
	 C7+7uC9LXMNNOB0DXhewf/2qMPc/h6ibY2yyV0xZu2G4TRga+sebtB6l7zXo+fup2Rewz
	 UcnwBY5x1HpjttTX6IWwNgFK6kIKxS+hC4V0cepwLd1ecM7++hlTzo4LZ6O+S0G17FUq1
	 38a3G5/pIG6TFUlhXwO3kKWVnbLtMsz9zGbJoKibAYflD0i0J/Kt1V90biXrJQKV4ELOq
	 3LXgHlai0//zn150pDmL7OLu8TlRI2hWWvQisTd8EE2Uow0q853OQEM5eONt47ONXiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300031;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=B08VYZ0CWLYZ6MJ7zTv2t8BsHysRIXMB0zbMWzoqhlg=;
	b=q08xAyXKtMdI2RvPTSzV6+1NVPnCiiCSC7bAXVgL2qkYnBnZ449V/5HyHZojnLWnJWD1
	 abi2L47MUUn/SvLxE8GLGg926l3nJr/sKl4euqExGNYYaRw35btiupTvkMb/tB81Axr8m
	 n8wqL0OhFiAApIcbcxumJHn/cXngMelsd4TLAk1dwz6mIPY9pu3xOhs9xyCj3CJ4uDZza
	 9FT6sSpjEySyj8TadzMQHTxk0pRbTUVICTutX7n1NASd6TZ0T5RNpDlXQhMWR+UGU8+JV
	 WNNdME0q5e30zlPokch2LacOl5qoIHe8ryWi52kjVvHKyceeLCS9exGw1WJtbDaMx3A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300031;
	bh=B08VYZ0CWLYZ6MJ7zTv2t8BsHysRIXMB0zbMWzoqhlg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q8fySlp83geS6t86ldRWnFhTf6Vk+eYYgEh+s1BnBpgYOoN9mYuHbX0xR+1c9jaEw
	 2mB/BJ4dJnwWSgb8zmT3a/wpcB2U+R2YO7F5Zmw0aPqPzDB3wbUREENtHhIphIFUfx
	 mM9/I60W7jJIV+OWxxh767YrJxm3TEqP6o6IrB3AqXarnPLT/UCpXrSegtLKHVjgJ9
	 Odt7EaiVIEEMQsqYG20xpd2BnzNqCY6sfox9FrXr+/WRltQV1ZnDNX7H4esZEdpdc3
	 0hPeGhoEbregOA9f8mmzFRLJi7BHz7rf01Y+Urztfk/GG2NdnUGei2fSp3rs0qI/bT
	 V+sUWKWZLQDKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8983860628;
	Sat, 26 Dec 2026 15:47:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D91A675
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CB13680DE6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dZUCAqegDRyn for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:47:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EA82F80C7E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ULH2IBbN
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EA82F80C7E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:06 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTz6x8DS2ct6mhTz8xIaAW; Sat, 26 Dec 2026 16:47:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300026; bh=bVh8NaX3d2JglWtMveC1qivpwgrxwYr9kp3lI9nw+G8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ULH2IBbNH2E6aRCL/b4U2suBa4LNYvxMvXIjrBL6+nBv8uuvWZMBwAkThIN2fxC9Z
 UbV6946OX06f+3GjU+/yKV4/KjQGOu+VrLy6AT8vT9b7J0F5uV6p5tNwgV+8kYIcB6
 f8UazLy5xGGi7XMgZM8gTVRCIG8UrtWW/9axw272YXeDlnG4yFmyEcrBkn8abKoNR9
 PBlSnx5/U9QQOYY9TjVXxegkg/tSMiasHLg8ex0qxX+1AZ2qBg0sUUtMsxTW8jfG7b
 rKKO1o59LdKfyRz+b6l0PJ79J5hUr1L8eody0A9xz+1YQriIaYxcJQC6Z4LUvyshQx
 TmRhZpy7shjFA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, ju.o@free.fr, thomas.petazzoni@bootlin.com,
 james.hilliard1@gmail.com, fiona.klute@gmx.de
In-Reply-To: <20261119095629.1990220-5-angelo.compagnucci@gmail.com>
References: <20261031143617.445438-1-angelo.compagnucci@gmail.com>
 <20261119095629.1990220-1-angelo.compagnucci@gmail.com>
 <20261119095629.1990220-5-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 16:47:06 +0100
Message-ID: <179830002653.3125045.7668005176838817388@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJJyKTnsoiL90SRa8e4L/2iWSEOmNatqxyHebwh7+XoU0r0vWO0V1lcbL/Ejus8bTGlyzKNFihpFcmyRmx+YCbaQgk+keun8rAGHJDGCPeZlmMxf4NPb
 YibSmQXbs9lRRe6JgpNAte9omb5b49aO0cf1xtVlDM0itcNivkW+gdCmW3cSkf+k5dZdSOOWoUR3k0JaPX6bIIkaMuUgXrl7aDjOP8VN5Vusl9YrFBVTZYM+
 Ps4sNgRuTLI6QkzfafiqygIHyp3YKiwmrRrRmiRRpsNuqyh44OFsxOaPp7ef3mkZv1G5w2lzhjBM0yum7jqK5Wa4Vi3mBm1O96fCnEuroaTQ+R0hRf3z+vgx
 DNVDqQsDE2hccttsvFMzFnos0jyBkrjvTzAf0Kq3xzjnUwon5w0NHMExtB5AoT+iPbnj63xu
Subject: Re: [Buildroot] [PATCH v3 5/6] package/python-web2py: rework the
 init script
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

Hi Angelo,

> +	while start-stop-daemon --stop --test --quiet --pidfile "$PIDFILE" \

With a stand-in that kept reporting the process alive, stop printed OK
and never returned. restart also calls start if stop fails. Here's a
ten-second limit I tried. Normal restart worked. Both a failed stop and
a stuck process kept the PID file and prevented a second start.

--- a/package/python-web2py/S51web2py
+++ b/package/python-web2py/S51web2py
@@ -29,22 +29,27 @@
 	printf 'Stopping %s: ' "$DAEMON"
 	start-stop-daemon --stop --pidfile "$PIDFILE" --exec /usr/bin/python3
 	status=$?
-	if [ "$status" -eq 0 ]; then
-		echo "OK"
-	else
+	if [ "$status" -ne 0 ]; then
 		echo "FAIL"
 		return "$status"
 	fi
+	tries=10
 	while start-stop-daemon --stop --test --quiet --pidfile "$PIDFILE" \
 		--exec /usr/bin/python3; do
-		sleep 0.1
+		if [ "$tries" -eq 0 ]; then
+			echo "FAIL"
+			return 1
+		fi
+		sleep 1
+		tries=$((tries - 1))
 	done
+	echo "OK"
 	rm -f "$PIDFILE"
 	return "$status"
 }
 
 restart() {
-	stop
+	stop || return $?
 	start
 }

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
