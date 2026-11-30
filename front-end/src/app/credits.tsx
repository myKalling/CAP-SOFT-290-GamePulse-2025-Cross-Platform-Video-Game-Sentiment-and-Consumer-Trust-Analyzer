import { StyleSheet, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { ThemedText } from '@/components/themed-text';
import { ThemedView } from '@/components/themed-view';
import { ExternalLink } from '@/components/external-link';
import { BottomTabInset, MaxContentWidth, Spacing } from '@/constants/theme';

const Credits = () => {
  return (
    <ThemedView style={[styles.container, { flex: 1 }]}>
      <SafeAreaView style={[styles.safeArea, { flex: 1 }]}>
        <ThemedText type="title" style={styles.title}>
          Credits
        </ThemedText>

        <View style={[styles.borderColor, { alignItems: 'center' }]}>
        <ThemedText>Steam API: </ThemedText>
         
          <ExternalLink style={{ marginLeft: Spacing.two, textDecorationLine: 'underline', color: '#ba191b' }} 
          href="https://partner.steamgames.com/doc/webapi/IUserReviewsService">
            IUserReviewsService
          </ExternalLink>
        
        </View>

        <View style={[{ alignItems: 'center' }]}>
        <ThemedText>Xbox Github used: </ThemedText>
         
          <ExternalLink style={{ marginLeft: Spacing.two, textDecorationLine: 'underline', color: '#ba191b' }} 
          href="https://github.com/lucasromerodb/xbox-store-api">
            lucasromerodb/xbox-store-api
          </ExternalLink>
        
        </View>

        <View style={[styles.borderColor,{ alignItems: 'center' }]}>
        <ThemedText>IGDB API: </ThemedText>
         
          <ExternalLink style={{ marginLeft: Spacing.two, textDecorationLine: 'underline', color: '#ba191b' }} 
          href="https://api.igdb.com">
            IGDB API
          </ExternalLink>
        </View>
        
        <View style={[{ alignItems: 'center' }]}>
          <ThemedText >RAWG API</ThemedText>

            <ExternalLink style={{ marginLeft: Spacing.two, textDecorationLine: 'underline', color: '#ba191b' }} 
            href="https://rawg.io/apidocs">
              Explore RAWG Video Games Database API
            </ExternalLink>
        </View>

        <View style={[styles.borderColor, { alignItems: 'center' , marginTop: Spacing.three }]}>
        <ThemedText>Color Palette used: </ThemedText>
         
          <ExternalLink style={{ marginLeft: Spacing.two, textDecorationLine: 'underline', color: '#ba191b' }} 
          href="https://www.pinterest.com/pin/19-red-and-gray-color-palette-color-palette-with-eerie-black-hex-161a1d-gray-hex-807978-s--151222499981055957/">
            Red and Gray Color Palette
          </ExternalLink>
        
        </View>
       </SafeAreaView>
    </ThemedView>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    justifyContent: 'center',
    flexDirection: 'row',
  },
  safeArea: {
    flex: 1,
    paddingHorizontal: Spacing.four,
    alignItems: 'center',
    gap: Spacing.three,
    paddingBottom: BottomTabInset + Spacing.three,
    maxWidth: MaxContentWidth,
  },
  title: {
    textAlign: 'center',
  },
  borderColor:{
    textAlign: 'center',
    gap: Spacing.three,
    alignSelf: 'stretch',
    paddingHorizontal: Spacing.three,
    paddingVertical: Spacing.four,
    borderRadius: Spacing.four,
    backgroundColor: '#dedce4',
  },
});

export default Credits;